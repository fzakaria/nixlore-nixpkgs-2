From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] iortcw, openjk: use libjpeg_original instead of libjpeg_turbo
Date: Thu, 12 Nov 2020 02:55:10 +0000
Message-ID: <103537@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/103537
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

So they run from Steam without errors
```
"Failed loading /nix/store/j5ryksisijvk09mxsw8858dzkhp3vhm6-iortcw/opt/iortcw/renderer_sp_opengl1_x86_64.so: /steamrt/amd64/usr/lib/x86_64-linux-gnu/libjpeg.so.62: version `LIBJPEGTURBO_6.2' not found (required by /nix/store/j5ryksisijv"
Failed to load renderer
```
```
Sys_LoadDll(/nix/store/dy73dr917bdmw2s0q5vxm1ksdgv5jix1-OpenJK-2020-07-03/opt/JediAcademy/rdsp-vanilla_x86_64.so) failed: "Failed loading /nix/store/dy73dr917bdmw2s0q5vxm1ksdgv5jix1-OpenJK-2020-07-03/opt/JediAcademy/rdsp-vanilla_x86_64.so: /steamrt/amd64/usr/lib/x86_64-linux-gnu/libjpeg.so.62: version `LIBJPEGTURBO_6.2' not found (required by /nix/store/dy73dr917bd"
```
###### Things done

- [x] Tested using sandboxing ([nix.useSandbox](https://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](https://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [ ] Ensured that relevant documentation is up to date
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/103537
base-commit: 2f75dece241ea15bb20b4a2d055dfd4bbf0163d1
