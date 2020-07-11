From: "eljojo" <eljojo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] Bump Roon-Server to latest version and fix bug
Date: Sat, 11 Jul 2020 16:52:08 +0000
Message-ID: <92945@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/92945
X-GitHub-Login: eljojo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change
Update to the newest Roon version and fix bug with ZLib.

The newest version of Roon [won't work without zlib](https://community.roonlabs.com/t/roon-core-build-571-wont-boot-on-nixos-vm-linux/111217). It took me a while to figure this out and truth being told I'm not fully sure this is the best way of going about it.

I run this at home and it works fine, but I'd prefer adding the appropriate zlib into a PATH somehow, instead of making symbolic links. Will this even survive garbage collection?

Can Mono's [DLL mapping](https://www.mono-project.com/docs/advanced/pinvoke/dllmap/) be used somehow?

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
GitHub: https://github.com/NixOS/nixpkgs/pull/92945
base-commit: 3970e7a1c07c0c17e5e6b1ab93b27d7f9e9570af
