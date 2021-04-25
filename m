From: "wagnerf42" <wagnerf42@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nvidiaLegacy340 not working: using the wrong libGL.so file
Date: Sun, 25 Apr 2021 14:11:33 +0000
Message-ID: <120602@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/120602
X-GitHub-Login: wagnerf42
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**

the nvidia legacy 340 does not work (has been failing for a long time).
i recently got a newer (still legacy 340) gpu but it did not affect the issue.
i'm currently on nixos 20.09.

launching any opengl app fails.
glxgears for example tells me "couldn't get an rgb double buffered visual".

However if I look closer it's not using the right libGL.so :

 ldd /nix/store/v9ndzvazn5fb8762a2r15zna5hy35429-glxinfo-8.4.0/bin/glxgears   
        linux-vdso.so.1 (0x00007ffddef5d000)
        libGL.so.1 => /nix/store/rqa88mn1vmmxypw001sa0rx116ivrvf7-libGL-1.3.2/lib/libGL.so.1 (0x00007f0f726da000)

if i export LD_LIBRARY_PATH to LD_LIBRARY_PATH="/run/opengl-driver/lib:/run/opengl-driver-32/lib" then **everything starts working**.

i'm not sure how opengl dynamic libraries are supposed to work but is there a way to fix this ?

**To Reproduce**
nothing special to do. just use services.xserver.videoDrivers = ["nvidiaLegacy340"];

**Expected behavior**
opengl should work. i guess ldd on glxgears should redirect to the good libGL.so



**Notify maintainers**

@baracoder 

**Metadata**

 - system: `"x86_64-linux"`
 - host os: `Linux 5.4.107, NixOS, 20.09.3588.d395190b24b (Nightingale)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.10`
 - channels(root): `"musnix, nixpkgs-20.09.3588.d395190b24b"`
warning: Nix search path entry '/nix/var/nix/profiles/per-user/root/channels/nixos' does not exist, ignoring
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixpkgs`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/120602
