From: "SuperSamus" <SuperSamus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: AppImages can't get past `tauri-utils`' check
Date: Sun, 13 Nov 2022 00:29:58 +0000
Message-ID: <200955@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/200955
X-GitHub-Login: SuperSamus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
I'm trying to package an AppImage made in [Tauri](https://github.com/tauri-apps/tauri), but when running [these lines of code](https://github.com/tauri-apps/tauri/blob/3b98141aa26f74c641a4090874247b97079bd58a/core/tauri-utils/src/lib.rs#L294-L310), which checks whether an AppImage is actually running from a mounted directory, they fail the check and prevent going any further with the application. (It also happens with `appimage-run`.)

### Steps To Reproduce
Try launching `opengoal-launcher` from [my branch](https://github.com/SuperSamus/nixpkgs/tree/opengoal-launcher).

### Expected behavior
I would expect this error to not appear.

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.0.7-zen1, NixOS, 22.11 (Raccoon), 22.11.20221112.d8f2c4d`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.11.0`
 - channels(root): `"nixos"`
 - channels(user): `""`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/200955
