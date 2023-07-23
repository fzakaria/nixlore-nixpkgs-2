From: "Svenum" <Svenum@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Handbrake: Cannot load libnvidia-encode.so.1
Date: Sun, 23 Jul 2023 00:02:28 +0000
Message-ID: <244934@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/244934
X-GitHub-Login: Svenum
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
If I install Handbrake it wont be able to use the nvenc encoding option.

### Steps To Reproduce
Steps to reproduce the behavior:
1. Enable Nvidia Drive with openGL (https://nixos.wiki/wiki/Nvidia)
2. install Handbrake (environment.systemPackages = with pkgs; [ handbrake ];)
3. Open Handbrake and search in the Videos Tab for Nvenc Encoding

### Expected behavior
There should be the Option to use the Nvenc Encoding Option.

### Screenshots
![Screenshot_20230723_015631](https://github.com/NixOS/nixpkgs/assets/43136984/4df7d6f8-91ed-4c0f-b92a-ff49a29c7458)

### Additional context
I use Flake. Maybe the reason is that stdenv.isLinux does not work correctly. The nv-codec-headers only get installed if stdenv.isLinux is true.

### Notify maintainers
@Anton-Latukha
@wmertens

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.1.36, NixOS, 23.11 (Tapir), 23.11.20230701.645ff62`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.15.1`
 - channels(root): `"nixos"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/244934
