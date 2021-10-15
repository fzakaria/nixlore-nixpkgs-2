From: "shaunsingh" <shaunsingh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Neovide: "Wayland-1.19.0 is marked as broken, refusing to evaluate." failing to build/install on nixpkgs-unstable
Date: Fri, 15 Oct 2021 18:12:25 +0000
Message-ID: <141788@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/141788
X-GitHub-Login: shaunsingh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
Neovide fails to install via `nix-env -iA nixpkgs.neovide`

### Steps To Reproduce
Steps to reproduce the behavior:
1. Open up a terminal (currently I'm on aarch64-darwin, but I think this should be reproducible on different platforms)
2. `nix-env -iA nixpkgs.neovide` (or use home-manager/nix-darwin/nixOS)
3. Wait for it to give the mentioned error

### Expected behavior
Neovide should install and run as expected

### Screenshots
https://user-images.githubusercontent.com/71196912/137532659-549e1185-ac62-47ca-9d58-0187ea3f33cb.png

(text form)
```zsh
nix-env -iA nixpkgs.neovide
installing 'neovide-unstable-2021-08-08'
error: Package ‘wayland-1.19.0’ in /nix/store/xgy9w3r9a8g1c3si2sx3fy9x0wblkmfl-nixpkgs-21.11pre320922.ee084c02040/nixpkgs/pkgs/development/libraries/wayland/default.nix:107 is marked as broken, refusing to evaluate.
```
### Additional context
Might be a result of this: https://github.com/NixOS/nixpkgs/pull/128290/files

### Notify maintainers
@teto
@ck3d

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```zsh
 - system: `"aarch64-darwin"`
 - host os: `Darwin 21.1.0, macOS 12.0`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.4pre20210922_bcd73eb`
 - channels(shauryasingh): `"darwin"`
 - channels(root): `"nixpkgs-21.11pre320922.ee084c02040"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixpkgs`
```
Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute: 
# a list of nixos modules affected by the problem
module:
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/141788
