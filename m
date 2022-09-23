From: "davidak" <davidak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Chrome does not use hardware acceleration
Date: Fri, 23 Sep 2022 11:01:28 +0000
Message-ID: <192599@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/192599
X-GitHub-Login: davidak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

A lot of features are disabled at chrome://gpu/.

![Screenshot from 2022-09-23 04-23-30](https://user-images.githubusercontent.com/91113/191944225-7a81e399-305d-4475-a3e1-78c9ee321058.png)

>Use hardware acceleration when available

is enabled at chrome://settings/system and i have working drivers for my GPU.

### Steps To Reproduce
Steps to reproduce the behavior:
1. open chrome://gpu/
2. check if hardware acceleration works

### Expected behavior
In best case, everything should work.

### Additional context
I specifically need WebGL to test Third Room (https://github.com/matrix-org/thirdroom/issues/330).

My GPU is an AMD RX 6600XT using `amdgpu` driver.

Also using:

`hardware.opengl.extraPackages = with pkgs; [ amdvlk rocm-opencl-icd rocm-opencl-runtime ];`

HW Acceleration for open source AMD driver is blacklisted by default. Ignoring the blacklist does not help.

https://www.khronos.org/webgl/wiki/BlacklistsAndWhitelists#Chrome_on_Linux

**Workaround**: It works out-of-the-box in Edge, so i used that for testing.

### Notify maintainers
@primeos

### Metadata
 - system: `"x86_64-linux"`
 - host os: `Linux 5.15.67, NixOS, 22.05 (Quokka), 22.05.3065.178fea1414a`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.8.1`
 - channels(root): `"home-manager-22.05.tar.gz, nixos-22.05, nixos-hardware, nixos-unstable"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/192599
