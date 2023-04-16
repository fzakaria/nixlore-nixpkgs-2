From: "JonBoyleCoding" <JonBoyleCoding@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: `obs-studio` Browser Source - Hardware Acceleration not Enabled
Date: Sun, 16 Apr 2023 13:37:03 +0000
Message-ID: <226468@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/226468
X-GitHub-Login: JonBoyleCoding
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
`obs-studio` package (both 22.11 (v 28.1.2) and unstable (v 29.0.2)) for some reason does not have hardware acceleration enabled, whereas the flatpak version does by default. Running on a machine with an NVIDIA GPU.

### Steps To Reproduce
Steps to reproduce the behavior:
1. Install via `nix-shell -p obs-studio`
2. Run obs
3. Add browser source and point to `chrome://gpu`

### Expected behavior
Hardware acceleration should be enabled (if possible) with OpenGL enabled.

### Screenshots

nix installed version
![image](https://user-images.githubusercontent.com/630329/232314285-464d14bd-eadd-4e02-85f4-55739208f32f.png)

flatpak version
![image](https://user-images.githubusercontent.com/630329/232315081-7861745f-95c4-4ad4-abc2-31ccddafe315.png)


### Additional context
Without this, WebGL based websites do not work such as `foundryvtt`.

### Notify maintainers
@jb55 @MP2E @V @miangraham

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 5.15.106, NixOS, 22.11 (Raccoon), 22.11.3689.fda0d99c2cb`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.11.1`
 - channels(root): `"nixos-22.11"`
 - channels(myusername): `"home-manager-22.11.tar.gz"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/226468
