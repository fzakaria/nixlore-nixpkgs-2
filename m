From: "sund3RRR" <sund3RRR@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Failed to realize renderer of type 'GskGLRenderer' for surface 'GdkWaylandToplevel' on non-NixOS systems
Date: Thu, 20 Jul 2023 08:26:37 +0000
Message-ID: <244459@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/244459
X-GitHub-Login: sund3RRR
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
On non-NixOS systems an error appears in the console when starting the GTK4 applications:
```console
Gsk-Message: 11:05:21.626: Failed to realize renderer of type 'GskGLRenderer' for surface 'GdkWaylandToplevel': Failed to create EGL display
```
I noticed it in this packages:
- Amberol
- Fragments
- Collision (when packaging it)
- rtfm (when packaging it)
- Plots (when packaging it, because of it I created the issue)

it seems that in most cases the program does not break in any way, but not in the case of `Plots`.
### Steps To Reproduce
Steps to reproduce the behavior:
1. Install `nix-env` on non-NixOS system
2. Install any `gtk4` application
3. Run it from terminal

### Expected behavior
No errors and warnings.

### Screenshots
![image](https://github.com/NixOS/nixpkgs/assets/73298492/d9fa33dd-147f-49c9-a38f-aec07b63205d)
![image](https://github.com/NixOS/nixpkgs/assets/73298492/89ab6cbb-659a-46a3-a3e1-cef59337444c)
![image](https://github.com/NixOS/nixpkgs/assets/73298492/120ea890-87a6-4896-9cc3-c3e39867550e)


### Metadata
```console
 - system: `"x86_64-linux"`
 - host os: `Linux 6.1.0-10-amd64, Debian GNU/Linux, 12 (bookworm), nobuild`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.16.1`
 - channels(root): `"nixpkgs"`
 - nixpkgs: `/home/sunder/.nix-defexpr/channels/nixpkgs`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/244459
