From: "Derpford" <Derpford@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/8] Gzdoom: Add mpg123 to RPATH
Date: Fri, 17 Jul 2020 06:02:29 +0000
Message-ID: <93329@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/93329
X-GitHub-Login: Derpford
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change
Due to the [removal of fmod](https://github.com/NixOS/nixpkgs/issues/10213), gzdoom's mp3 handling has been somewhat broken, and loading a .wad or .pk3 that has an mp3 in it can cause crashes. This change prevents the crash by adding mpg123's location to gzdoom's RPATH, ensuring that gzdoom doesn't panic when it can't find it in all the other places it looks (apparently it was checking everywhere from openAL's folder to SDL2's folder, but not in mpg123's own folder).

###### Things done

- [ ] Tested using sandboxing ([nix.useSandbox](https://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](https://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [ ] Ensured that relevant documentation is up to date
- [ ] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/93329
base-commit: 6148f6360310366708dff42055a0ba0afa963101
