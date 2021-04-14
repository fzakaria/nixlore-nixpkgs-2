From: "Radvendii" <Radvendii@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: appimage-run cache requires sudo to remove
Date: Wed, 14 Apr 2021 17:31:43 +0000
Message-ID: <119442@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/119442
X-GitHub-Login: Radvendii
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
the files appimage-run produces in `$HOME/.cache/appimage-run/` require sudo privileges to remove. This isn't a huge problem for me personally because I have sudo privileges, but it's not great UX, and it might cause problems for multi-user setups.

**To Reproduce**
Steps to reproduce the behavior:
1. `nix-shell -p appimage-run --run "appimage-run Some.AppImage"`
2. `rm -rf ~/.cache/appimage-run`
3. permission denied.

**Expected behavior**
Files in `$HOME/.cache` are removable by me without sudo.

**Notify maintainers**
@symphorien @bignaux @timokau touched appimage-run somewhat recently.

**Metadata**
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
 - system: `"x86_64-linux"`
 - host os: `Linux 5.10.27, NixOS, 21.05pre281538.9e377a6ce42 (Okapi)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.4pre20210326_dd77f71`
 - channels(root): `"nixos-21.05pre281538.9e377a6ce42, nixos-hardware"`
 - channels(qolen): `"home-manager"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute:appimage-run
# a list of nixos modules affected by the problem
module:
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/119442
