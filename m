From: "X9VoiD" <X9VoiD@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: udev events are not forwarded to FHS nix shells
Date: Tue, 14 Jun 2022 03:56:56 +0000
Message-ID: <177598@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/177598
X-GitHub-Login: X9VoiD
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
Udev events are not forwarded from host to FHS nix-shell.

### Steps To Reproduce
1. Create the following shell.nix.
```nix
{ pkgs ? import <nixpkgs> {} }:

(pkgs.buildFHSUserEnv {
    name = "udev-env";
    targetPkgs = pkgs: (with pkgs; [ udev ]);
    runScript = "bash";
}).env
```
2. `nix-shell`
3. `udevadm monitor`
4. Replug any device.

### Expected behavior
Events should be printing.
![image](https://user-images.githubusercontent.com/10338031/173488459-f73185a6-a9c6-4606-bfc1-abfe94c3dc2c.png)

However, nothing is printed inside the FHS environment.

### Additional context
When run side-by-side:
![image](https://user-images.githubusercontent.com/10338031/173488867-c2f97e59-e364-4bc3-84d5-56a482fbef8a.png)
Left side is the FHS-env shell while the right side is a normal shell.

### Notify maintainers
@sowelisuwi

### Metadata
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 5.18.0, NixOS, 22.05 (Quokka), 22.05.866.1f8d88087a3`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.8.1`
 - channels(root): `"nixos-22.05"`
 - channels(oscar): `""`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/177598
