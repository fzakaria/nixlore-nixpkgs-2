From: "manuelbb-upb" <manuelbb-upb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: VirtualboxGuestAdditions don't build for kernel 5.18
Date: Tue, 26 Jul 2022 15:32:25 +0000
Message-ID: <182985@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/182985
X-GitHub-Login: manuelbb-upb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Steps To Reproduce
Steps to reproduce the behavior:
In the `configuration.nix`
1. Set kernel to 5.18.x via `boot.kernelPackages = pkgs.linuxPackages_latest;` or `boot.kernelPackages = pkgs.linuxPackages_zen;`.
2. Enable guest-additions: `virtualisation.virtualbox.guest.enable = true;`
3. (Enable installation of broken packages: `nixpkgs.config.allowBroken = true;`)

Then try to update with `sudo nixos-rebuild switch --upgrade`.

### Build log
[Link to gist](https://gist.github.com/manuelbb-upb/b1fbf8498b3e11bb8c311d2af12d807a)

### Additional context
This bug is known for other Linux derivations and patches seem to be available, see [this bugzilla report](https://bugs.gentoo.org/847097).

### Notify maintainers
@Yarny0 @alyssais

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
- system: `"x86_64-linux"`
 - host os: `Linux 5.15.55, NixOS, 22.05 (Quokka), 22.05.1974.d1ca40ea766`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.8.1`
 - channels(root): `"nixos-22.05"`
 - channels(user): `"home-manager-22.05.tar.gz, nixpkgs-unstable"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/182985
