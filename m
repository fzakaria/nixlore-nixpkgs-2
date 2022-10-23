From: "avevad" <avevad@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: telegram-desktop can't find dynamic dependency libXcursor
Date: Sun, 23 Oct 2022 19:10:11 +0000
Message-ID: <197415@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/197415
X-GitHub-Login: avevad
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
telegram-desktop searches for libXcursor.so and does not succeed. It leads to different cursors between the app and the system

### Steps To Reproduce
Steps to reproduce the behavior:
1. Install telegram-desktop
2. Configure some cursor theme in the system
3. telegram-desktop won't follow the cursor theme because libXcursor library wasn't found

### Expected behavior
telegram-desktop finds the Xcursor library and uses it to follow system cursor theme

### Screenshots
![Screenshot_20221024_000218](https://user-images.githubusercontent.com/31036072/197410806-2f232461-2565-4f3e-9db3-484a8862e286.png)

### Notify maintainers
@oxalica 

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 5.15.72, NixOS, 22.05 (Quokka), 22.05.3495.9ecc270f02b`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.8.1`
 - channels(root): `"nixos"`
 - channels(avevad): `"nixpkgs"`
 - nixpkgs: `/home/avevad/.nix-defexpr/channels/nixpkgs`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/197415
