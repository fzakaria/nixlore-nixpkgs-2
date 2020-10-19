From: "ju1m" <ju1m@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 00/10] apparmor: try again to fix and improve
Date: Mon, 19 Oct 2020 13:19:06 +0000
Message-ID: <101071@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/101071
X-GitHub-Login: ju1m
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This PR is **ready to be merged**. It re-introduces work done in https://github.com/NixOS/nixpkgs/pull/93457, hopefully without the [import-from-derivation](https://nixos.wiki/wiki/Import_From_Derivation) which was:
1. causing `hydra-eval-jobs` to crash because of https://github.com/NixOS/hydra/pull/825
2. and requiring the option `allow-import-from-derivation` to be set.

Old and wrong analysis believing `apparmorRulesFromClosure` is an IFD
Please, do not merge this PR before https://github.com/NixOS/hydra/pull/825 has been merged. It maintains a mergeable version of PR #93457, previously reverted due to a ~(so far not understood)~ problem raised by the hydra evaluation.
~It may or may not be caused by `allow-import-from-derivation = false`. More investigation is needed.~
This problem is due to the following:
1. To simplify the generation of AppArmor profiles, this PR introduces and uses `pkgs.apparmorRulesFromClosure`, which leverages IFD (import-from-derivation) via `pkgs.closureInfo`.
2. However, requiring IFD means that `hydra-eval-jobs` now [needs to perform builds](https://github.com/Gabriel439/haskell-nix/issues/6#issuecomment-270164683) simply to do its task of listing Hydra jobs in a big JSON object for `hydra-eval-jobset`. For that reason or another, @vcunat [informed us](https://github.com/NixOS/nixpkgs/pull/93457#issuecomment-705400954) that: "_import-from-derivation is better avoided in the official nixpkgs repo (not sure if there's some rule on that) and it's intentionally disabled on Hydra.nixos.org_", causing all NixOS tests depending on packages or services using `pkgs.apparmorRulesFromClosure` to fail on [hydra.nixos.org](hydra.nixos.org).
3. [hydra-eval-jobs](https://github.com/NixOS/hydra/blob/master/src/hydra-eval-jobs/hydra-eval-jobs.cc) is used on [hydra.nixos.org](hydra.nixos.org) to eval [nixos/release-combined.nix](https://github.com/NixOS/nixpkgs/blob/master/nixos/release-combined.nix) where an [aggregate optimization](https://github.com/NixOS/hydra/issues/715) is used, but if one of the `constituents` of this aggregation fails then the overall jobset generation (in JSON) fails with:
```
$ NIX_PATH= hydra-eval-jobs -I . nixos/release-combined.nix --option allow-import-from-derivation false --verbose
[…]
error: [json.exception.type_error.302] type must be string, but is null
```
The **good news** is that this bug is being fixed by @samueldr in https://github.com/NixOS/hydra/pull/825, such that `hydra-eval-jobs` now ignores failing aggregated jobs instead of crashing:
```
$ NIX_PATH= hydra-eval-jobs -I . nixos/release-combined.nix --option allow-import-from-derivation false --verbose
[…]
  "nixos.tests.transmission.x86_64-linux": {                                                                                                                                                                                                                   
    "error": "error: --- EvalError --- hydra-eval-jobs\nattempted to realize '/nix/store/f46p5hlwks57rmxdpm0jkixlq1mf5dw4-apparmor-utils-2.13.5.drv' during evaluation but 'allow-import-from-derivation' is false"                                            
  },
[…]
```
In that example I've added `nixos.tests.transmission` amongst aggregated jobs in [nixos/release-combined.nix](https://github.com/NixOS/nixpkgs/blob/master/nixos/release-combined.nix), commenting all others in [nixos/release-combined.nix](https://github.com/NixOS/nixpkgs/blob/master/nixos/release.nix) to get a quick run (because running on all jobs takes… ~5 hours on my computer). By lack of time and computer power, I was unable to bisect which aggregated tests were failing, but I was able to reproduce that crashing with all tests enabled, and no more crashing with https://github.com/NixOS/hydra/pull/825.

The **bad news** is that adding AppArmor profiles using `pkgs.apparmorRulesFromClosure` will potentially disable tests on [hydra.nixos.org](hydra.nixos.org) down the road, maybe a lot of them eventually.
If those cases are considered important enough to not be disabled, one could:
1. Use another Hydra instance where IFD is enabled, and maybe write a `nixos/release-ifd.nix` aggregating only those important tests.
2. Not use `pkgs.apparmorRulesFromClosure` on the concerned services/packages, by listing manually all the dependencies, though this could be very hard to maintain for many services/packages.
3. Write less secure AppArmor rules globbing over the whole `/nix/store`, instead of limiting them to the packages of a closure.

###### Motivation for this change
See PR #93457.

###### Things done
- [X] Revert commit 420f89ceb267b461eed5d025b6c3c0e57703cc5c
- [X] Fix `logprof.conf` generation by removing the [import-from-derivation](https://nixos.wiki/wiki/Import_From_Derivation) (IFD) caused by `builtins.readFile` on the `apparmor-utils` derivation.
- [X] Update to latest major AppArmor release : [3.0.1](https://gitlab.com/apparmor/apparmor/-/wikis/Release_Notes_3.0).
- [X] Add an optional `name` attribute to `apparmorRulesFromClosure` to make listing `/nix/store/` more human readable, so that there is some context rather than hundreds of paths designated "apparmor-closure-rules".
- [X] Fix `aa-unconfined` not finding `netstat` nor `ss` at runtime because it overwrites `PATH`.
- [X] Move `bin.transmission-daemon` profile to Nixpkgs, and customize it in NixOS with `local/bin.transmission-daemon`.
- [X] Add `nixos/tests/apparmor.nix`, testing AppArmor is enabled in the kernel and `apparmorRulesFromClosure` works.
- [X] Disable `security.apparmor.killUnconfinedConfinables` by default, but enable it in `nixos/modules/profiles/hardened.nix`.

- [X] Tested using sandboxing ([nix.useSandbox](https://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](https://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [X] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [X] Ensured that relevant documentation is up to date
- [X] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/101071
base-commit: d239bc36439f4f1457c5c70ad59f8a737989d79a
