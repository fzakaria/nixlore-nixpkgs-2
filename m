From: "davidkna" <davidkna@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: `swapDevices` with `randomEncryption` enabled don't work if `device` contains `:` character
Date: Sat, 29 Jan 2022 11:21:38 +0000
Message-ID: <157269@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/157269
X-GitHub-Login: davidkna
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
Since the last unstable update, `swapDevices` when used with a device that contain a colon like `/dev/md/host:name` or `/disk/by-id/md-uuid-00000000:00000000:00000000:00000000` with `swapDevices.*.randomEncryption = true` fail with:
```
error: store path ...-unit-script-mkswap-dev-md-host:name-start contains illegal character ':'
```
### Steps To Reproduce
Steps to reproduce the behavior:
1. Set
 ```
  swapDevices = [{
    # Or any path with a colon that if tested
    device = "/dev/md/disk:name";
    randomEncryption.enable = true;
  }];
```
### Expected behavior
Colons don't leak into the script name, and device paths with a colon are supported (again) in this scenario.

### Screenshots
If applicable, add screenshots to help explain your problem.

### Additional context
Add any other context about the problem here.

### Notify maintainers

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 5.15.16, NixOS, 22.05 (Quokka)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.5.1`
 - channels(david): `""`
 - channels(root): `"nixos-22.05pre348581.c07b471b52b"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/157269
