From: "06kellyjac" <06kellyjac@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] cosign: use buildFlagsArray
Date: Wed, 21 Apr 2021 07:56:38 +0000
Message-ID: <120034@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120034
X-GitHub-Login: 06kellyjac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

~Bump cosign to `0.3.1`~ Bump already done, details below still apply to what was changed in #120029

Add ldflags to make the release smaller (21 MB -> 19 MB) and version info

The upstream release looks like follows:
```
GitVersion:    v0.3.1
GitCommit:     76fde761a4e016c57293113ee1362f1c24a647cb
GitTreeState:  clean
BuildDate:     '2021-04-20T22:40:17Z'
GoVersion:     go1.16.3
Compiler:      gc
Platform:      linux/amd64
```
Left out the other parts that are commonly skipped in nixpkgs like date etc as they're better left as the default
```
GitVersion:    v0.3.1
GitCommit:     unknown
GitTreeState:  unknown
BuildDate:     unknown
GoVersion:     go1.16.3
Compiler:      gc
Platform:      linux/amd64
```
Move the ldflags change to set buildArrayFlags directly within bash. I was going to link the linter that catches this & the reason behind this change but I can't find it now :upside_down_face:  @SuperSandro2000 do you remember?

I've also added myself as a maintainer if you dont mind @LeSuisse

###### Things done

- [X] Tested using sandboxing ([nix.useSandbox](https://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](https://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [X] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
- [X] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [X] Ensured that relevant documentation is up to date
- [X] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/120034
base-commit: 0425d81848bbe12415f001a1d9915532e99fc899
