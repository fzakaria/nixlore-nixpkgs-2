From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: waypipe package doesn't seem to import enough drivers
Date: Tue, 29 Mar 2022 02:38:03 +0000
Message-ID: <166177@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/166177
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
trying to run the `waypipe` example from upstream repo in nix-shell throws errors related to not being able to find drivers.

### Steps To Reproduce
```console
spiral@xps:~$ nix-shell -p waypipe

[nix-shell:~]$ waypipe ssh root@192.168.0.240 weston-terminal
```

### Expected behavior
`weston-terminal` app opens GUI on my local machine while running on remote server.

### Screenshots
```console
MESA-LOADER: failed to open iris: /run/opengl-driver/lib/dri/iris_dri.so: cannot open shared object file: No such file or directory (search paths /run/opengl-driver/lib/dri, suffix _dri)
failed to load driver: iris
MESA-LOADER: failed to open kms_swrast: /run/opengl-driver/lib/dri/kms_swrast_dri.so: cannot open shared object file: No such file or directory (search paths /run/opengl-driver/lib/dri, suffix _dri)
failed to load driver: kms_swrast
MESA-LOADER: failed to open swrast: /run/opengl-driver/lib/dri/swrast_dri.so: cannot open shared object file: No such file or directory (search paths /run/opengl-driver/lib/dri, suffix _dri)
failed to load swrast driver
C375575:  1.260203 [src/dmabuf.c:177] Failed to create gbm device from drm_fd
could not load cursor 'dnd-move'
could not load cursor 'dnd-copy'
could not load cursor 'dnd-none'
S1063:  1.278067 [src/mainloop.c:875] application has closed
```

### Notify maintainers
@primeos

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

```console
spiral@xps:~$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 5.11.0-46-generic, KDE neon, 5.23, nobuild`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.7.0`
 - channels(root): `"nixpkgs"`
 - channels(spiral): `""`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixpkgs`

```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/166177
