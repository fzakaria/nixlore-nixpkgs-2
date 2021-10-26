From: "ChrisOboe" <ChrisOboe@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Opengl/3D Rendering on slic3r, super-slicer and super-slicer-staging broken
Date: Tue, 26 Oct 2021 09:47:25 +0000
Message-ID: <142937@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/142937
X-GitHub-Login: ChrisOboe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
When starting slic3r (or the forks super-slicer or super-slicer-staging) it greets you with the following errors:
"./src/unix/glx11.cpp(626): assert ""Assert failure"" failed in InitVisual(): Failed to get a XVisualInfo for the requested attributes."
"./src/unix/glx11.cpp(493): assert ""vi"" failed in wxGLContext(): invalid visual for OpenGL"
"./src/gtk/window.cpp(3792): assert ""m_widget"" failed in DoSetSize(): invalid window"

After clicking continue on the error messageboxes the slicer starts up, but the 3D-Rendering is missing.

### Steps To Reproduce
Steps to reproduce the behavior:
1. start slic3r

### Expected behavior
No error messages on startup.
3D rendering is there after startup.

### Additional context
prusa-slicer, another fork of slic3r, works just fine.

### Notify maintainers
@bjornfor
@cab404
@Moredread

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
 ~  nix-info -m
warning: warning: Nix search path entry '/nix/var/nix/profiles/per-user/root/channels/nixos' does not exist, ignoring
error: file 'nixpkgs' was not found in the Nix search path (add it using $NIX_PATH or -I)

       at «string»:1:9:

            1| (import <nixpkgs> {}).system
             |         ^
 - system: `0`
 - host os: `Linux 5.14.14, NixOS, 21.11 (Porcupine)`
 - multi-user?: `no`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.5pre20211007_844dd90`
 - channels(root): `""`
warning: warning: Nix search path entry '/nix/var/nix/profiles/per-user/root/channels/nixos' does not exist, ignoring
error: file 'nixpkgs' was not found in the Nix search path (add it using $NIX_PATH or -I)

       at «string»:1:1:

            1| <nixpkgs>
             | ^
 - nixpkgs: `0`
```
Regarding the errors of nix-info: My nixos is built through flakes. I don't have set up any nix-channel. So these errors are unrelated to the bug report. I rebuild my system today based on nixos-unstable.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/142937
