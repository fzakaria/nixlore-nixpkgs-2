From: "Radvendii" <Radvendii@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] appimagekit: 2018-07-27 -> 2020-12-31
Date: Tue, 16 Mar 2021 07:23:15 +0000
Message-ID: <116501@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/116501
X-GitHub-Login: Radvendii
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change
appimagekit package is 2 years old, and broken as far as I can tell (see https://github.com/NixOS/nixpkgs/issues/116331). After this update, I'm no longer getting that error.

###### Comments

- I'm not sure I did the right thing adding `unset SOURCE_DATE_EPOCH` to the wrapper script. I don't really understand what that does, but `mkquashfs` was complaining about it being set, and this got it to shut up.
- I'm not sure if the version string cannot have hyphens in it or something, but "20180727" was difficult for me to parse, so I took the liberty of changing the version strings to "2020-12-31" and the like. Let me know if this isn't standard / allowed in nixpkgs and I'll change it back.

###### Things done

- [x] Tested using sandboxing ([nix.useSandbox](https://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](https://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [x] Tested compilation of all pkgs that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [ ] Ensured that relevant documentation is up to date
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/116501
base-commit: c1b57d687356f98feaa891ae192d763947dda247
