From: "wahjava" <wahjava@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Mesa 21.3.x resulting in flickering on Intel GPUs
Date: Mon, 03 Jan 2022 19:33:53 +0000
Message-ID: <153377@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/153377
X-GitHub-Login: wahjava
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

Mesa 21.3.2 present in `nixos-unstable` is causing [flickering in nheko](https://github.com/Nheko-Reborn/nheko/issues/865), and they point to [upstream bug](https://gitlab.freedesktop.org/mesa/mesa/-/issues/5782), not yet fixed as of now. Reverting to nixos-unstable  to Mesa 21.2.6 updates fixes the issue.

### Steps To Reproduce
Steps to reproduce the behavior:
0. Make sure you're using Intel GPU
1. Switch nixos channel to `59bfda72480`
2. Install `nheko`
3. Start `nheko`

### Expected behavior

No flickering should happen on the application screen. Mesa bug report has a video demonstrating the issue.

### Screenshots
If applicable, add screenshots to help explain your problem.

### Additional context
* [upstream bug in Mesa](https://gitlab.freedesktop.org/mesa/mesa/-/issues/5782)

### Notify maintainers

cc: @vcunat @primeos 

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
- system: `"x86_64-linux"`
- host os: `Linux 5.10.89, NixOS, 22.05 (Quokka)`
- multi-user?: `yes`
- sandbox: `yes`
- version: `nix-env (Nix) 2.5.1`
- channels(root): `"home-manager, nixos-22.05pre342525.59bfda72480"`
- channels(user): `"home-manager"`
- nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/153377
