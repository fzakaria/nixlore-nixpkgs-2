From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] xsecurelock: Add missing libraries
Date: Fri, 02 Oct 2020 23:59:47 +0000
Message-ID: <99428@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/99428
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

According to `configure.ac` from xsecurelock:

- [The XFixes extension is used to work around possible weird leftover state from compositors.](https://github.com/google/xsecurelock/blob/master/configure.ac#L172-L176)
- [This extension (Xxf86misc) doesn't really exist anymore, but served to counteract the (also no longer existing) AllowClosedownGrabs and similar X server settings.](https://github.com/google/xsecurelock/blob/master/configure.ac#L131-L135)

I tried to add this to see if it would fix the `INCOMPATIBLE COMPOSITOR` error when using with `picom`. This didn't work, but since I already had the trouble of trying this and it does seem that this improve the program in some way, I decided to open this PR.

###### Motivation for this change

###### Things done

- [ ] Tested using sandboxing ([nix.useSandbox](https://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](https://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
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
GitHub: https://github.com/NixOS/nixpkgs/pull/99428
base-commit: 26108ada864e6e7ccc423bcd0e48fbb3c36c278c
