From: "htkarabulut" <htkarabulut@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Read only filesystem after suspending and waking up the system
Date: Thu, 27 Apr 2023 00:34:54 +0000
Message-ID: <228429@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/228429
X-GitHub-Login: htkarabulut
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
When I suspend my system and open it back, I get a black screen for a while then it switches to a tty which spams read-only filesystem errors for journal path. Rarely, I am able to use the GNOME back and when I login and try to continue using it, I get read-only errors in every application (most of them crashes). I checked with ``ls -lha`` command and got a similar result that the filesystem is actually readonly. I checked the mounts and the mounts were also showing ``ro``.

### Steps To Reproduce
1. Suspend the system. You can suspend with various methods: Use the GNOME's power menu, use ``systemctl suspend`` and etc.
2. Wake the system after it suspends.
3. You will have a read only filesystem even if you had read-write one before suspending.

### Expected behavior
To have a read-write filesystem.

### Screenshots
![20230427_033647](https://user-images.githubusercontent.com/83316880/234731258-8b1b43ce-c481-4e78-89f6-184e370503b3.jpg)

### Additional context
- I have a filesystem with an encrypted btrfs on an NVMe drive.
- I have a laptop with ``GPU 0: NVIDIA GeForce GTX 1650`` and ``AMD Ryzen 5 5600H with Radeon Graphics``. (Lenovo ideapad 5 Pro 16")

### Notify maintainers

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
➜ ~  nix-shell -p nix-info --run "nix-info -m" 
 - system: `"x86_64-linux"`
 - host os: `Linux 5.15.105, NixOS, 22.11 (Raccoon), 22.11.3459.884e3b68be0`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.11.1`
 - channels(root): `"home-manager, nixos-22.11"`
 - channels(unitythemaker): `"home-manager-22.11.tar.gz"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/228429
