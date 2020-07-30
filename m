From: "lukego" <lukego@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/9] spacenav: init package and module
Date: Thu, 30 Jul 2020 13:27:16 +0000
Message-ID: <94234@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/94234
X-GitHub-Login: lukego
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

This PR adds hardware support for the 3Dconnexion Spacemouse (https://www.youtube.com/watch?v=4WBTJhXpnsc) to nixpkgs in general and Blender in particular.

Specifically,

- Package the [Spacenav](http://spacenav.sourceforge.net/) software packages `spacenavd`, `libspnav`, `spnavcfg`.
- Add option `spacenavSupport` to Blender (enabled by default);
- Patch Blender to recognize the device ID of the hardware unit that I bought in 2020 (have to contact Blender upstream about that patch separately.)

This works great for me! However I have to start `spacenavd` manually as root. (I tried writing a NixOS module to operate that but my first attempt hasn't worked and I'm a bit of a systemd n00b.)

###### Things done

- [ ] Tested using sandboxing ([nix.useSandbox](https://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](https://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [ ] Ensured that relevant documentation is up to date
- [ ] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/94234
base-commit: 07543f03ddec88f73ab7e6f3484d250869eb9d87
