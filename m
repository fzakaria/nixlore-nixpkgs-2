From: "pasqui23" <pasqui23@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] kwin: applying @tildearrow 's low latency patch
Date: Sun, 31 May 2020 00:30:37 +0000
Message-ID: <89234@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/89234
X-GitHub-Login: pasqui23
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change
On my personal laptop adding
```
kwin=prev.kwin.override(old:{
        patches=old.patches++[(
          final.fetchpatch{
            hash="sha256-bS0pDA6TJC+PHTMeeWs2jCZz24mL69PVKPhF897U66M=";
            url="https://tildearrow.zapto.org/storage/kwin-lowlatency/kwin-lowlatency-5.17.0.patch";
          }
        )];
      });
```
to `nixpkgs.overlays` drammatically improved performance and removed almost all suttering,including audio(?) suttering.

###### Things done

- [ ] Tested using sandboxing ([nix.useSandbox](https://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](https://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [X] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [X] Tested compilation of all pkgs that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
- [X] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [ ] Ensured that relevant documentation is up to date
- [ ] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/89234
base-commit: 2a16738d41ce73ab96633c7cb0ea97ed321aac3e
