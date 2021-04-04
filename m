From: "corpix" <corpix@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] racket: patching out runtime variant detection, fix #114993
Date: Sun, 04 Apr 2021 18:54:31 +0000
Message-ID: <118490@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/118490
X-GitHub-Login: corpix
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

`raco exe some-racket-file.rkt` is not working since update to Racket 8.0, see #114993

It fails because Racket try to detect a runtime variant reading a string from it's own executable. Of course it fails to correctly detect runtime type using this method because racket executable is a wrapper script.

This pull request removes patching out a runtime detection mechanism, hardcoding `'cs` runtime variant (because this is a variant built by racket derivation).

I don't like this solution. But maybe someone who will see this pull request could suggest a better way to mitigate the problem?

###### Things done

- [ ] Tested using sandboxing ([nix.useSandbox](https://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](https://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [X] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
- [X] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [ ] Ensured that relevant documentation is up to date
- [ ] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/118490
base-commit: 5bb92dfe3a277ff4e5150a86535d7c80393c01fb
