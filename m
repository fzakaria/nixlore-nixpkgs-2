From: "dacioromero" <dacioromero@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: sane-backends: fails to find any scanners
Date: Tue, 04 Apr 2023 02:24:13 +0000
Message-ID: <224569@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/224569
X-GitHub-Login: dacioromero
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

Simple Scan, Skanlite, and `scanimage -L` fail to find any scanners immediately on nixos-unstable.

### Steps To Reproduce

Steps to reproduce the behavior:
1. Have a WiFi enabled printer/scanner.
2. Enable avahi w/ nssmdns and sane
	```nix
    {
	  services.avahi.enable = true;
	  services.avahi.nssmdns = true;
      hardware.sane.enable = true;
	}
	```
4. Run `scanimage -L` and observe

### Expected behavior

SANE should be able to find printers and webcams (v4l).

### Screenshots

N/A

### Additional context
Reverting to sane-backends 1.1.1 allows `scanimage -L` to search for scanners again. 1.2.1 might be bugged or require more configuration.

https://github.com/NixOS/nixpkgs/pull/216017

### Notify maintainers

@symphorien 

### Metadata
```console
 - system: `"x86_64-linux"`
 - host os: `Linux 6.1.21, NixOS, 23.05 (Stoat), 23.05.20230330.e3652e0`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.13.3`
 - channels(root): `"nixos"`
 - channels(xxxxx): `"home-manager-22.05.tar.gz"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
 ```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/224569
