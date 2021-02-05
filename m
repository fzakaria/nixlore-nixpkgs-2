From: "lemaitre" <lemaitre@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Missing nvvp from cudatoolkit_11
Date: Fri, 05 Feb 2021 10:30:10 +0000
Message-ID: <112007@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/112007
X-GitHub-Login: lemaitre
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
The command `nvvp` fails because `${cudatoolkit_11}/libnvvp` is not built/generated.

**To Reproduce**
Steps to reproduce the behavior:
1. `nix-shell -p cudatoolkit_11`
2. `nvvp`

**Expected behavior**
The "Nvidia Visual Profiler" should open graphically.
Instead, we get:
```
/nix/store/1dddxw0mgxqk1dqdldy1iwvpg33a4ycc-cudatoolkit-11.0.3/bin/.nvvp-wrapped: line 3: /nix/store/1dddxw0mgxqk1dqdldy1iwvpg33a4ycc-cudatoolkit-11.0.3/bin/../libnvvp/nvvp: No such file or directory
```

**Additional context**

I use the standard Nvidia driver: `services.xserver.videoDrivers = [ "nvidia" ];`

**Notify maintainers**
@matthewbauer 

**Metadata**

 - system: `"x86_64-linux"`
 - host os: `Linux 5.4.81, NixOS, 20.09.2947.2b9daa020d4 (Nightingale)`
 - multi-user?: `no`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.10`
 - channels(root): `"nixos-20.09.2947.2b9daa020d4, nixos-unstable-21.03pre256292.296793637b2"`
 - channels(lemaitre): `""`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/112007
