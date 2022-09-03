From: "RossComputerGuy" <RossComputerGuy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Stoken causes ostree unusable on non-graphical systems
Date: Sat, 03 Sep 2022 06:14:07 +0000
Message-ID: <189550@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/189550
X-GitHub-Login: RossComputerGuy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
With a non-graphical system using `ostree`, it is impossible to get `ostree` working due to `stoken` (a dependency) requiring X11 by using a flag called `withGTK3`. However, other packages with optional graphical dependencies tend to check if the system has X11 set up.

### Steps To Reproduce
Steps to reproduce the behavior:
1. Create a nixOS system without X11 set up
2. Try building `ostree` or using `nix-shell -p ostree` (latter may not work)

### Expected behavior
`ostree` should be able to work

### Screenshots
If applicable, add screenshots to help explain your problem.

### Additional context
Add any other context about the problem here.
```
error: builder for '/nix/store/kd5xxyxa5ipdpihzqnfd76p1p78w99zc-gtk+3-3.24.33-2022-03-11.drv' failed with exit code 1;
       last 10 log lines:
       > Run-time dependency xkbcommon found: YES 1.4.0
       > Run-time dependency iso-codes found: YES 4.9.0
       > Run-time dependency tracker-sparql-3.0 found: YES 3.3.0
       > Did not find CMake 'cmake'
       > Found CMake: NO
       > Run-time dependency cairo-xlib found: NO (tried pkgconfig)
       >
       > meson.build:526:97: ERROR: Dependency "cairo-xlib" not found, tried pkgconfig
       >
       > A full log can be found at /build/source/build/meson-logs/meson-log.txt
       For full logs, run 'nix log /nix/store/kd5xxyxa5ipdpihzqnfd76p1p78w99zc-gtk+3-3.24.33-2022-03-11.drv'.
error (ignored): error: cannot unlink '/tmp/nix-build-xorg-server-21.1.3.drv-2/xorg-server-21.1.3': Directory not empty
error (ignored): error: cannot unlink '/tmp/nix-build-ghostscript-with-X-9.56.1.drv-3/ghostscript-9.56.1': Directory not empty
error: 1 dependencies of derivation '/nix/store/203hyzs3n80142hy3a2mhw54vlsl0dvj-gjs-1.72.0.drv' failed to build
error: 1 dependencies of derivation '/nix/store/fyjf4k12lbz15zwhz498sn4mms4wp8hn-stoken-0.92.drv' failed to build
error: 1 dependencies of derivation '/nix/store/xb7jwn06r4cljka4s415k9l7yzs6nnbg-ostree-2022.2.drv' failed to build
error: 1 dependencies of derivation '/nix/store/xdn9bs2wrzdagig1z49nlq0a2iwfjm96-flatpak.drv' failed to build
```
### Notify maintainers

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
$ nix-shell -p nix-info --run "nix-info -m"                                                                                                                                                                                                                                                                     [23:09:29]
these 3 paths will be fetched (0.33 MiB download, 1.72 MiB unpacked):
  /nix/store/51zlypw5hnf1b9lg56vlgfwla5zq1s9w-bash-interactive-5.1-p16-dev
  /nix/store/viwmk7z6fxrd1xc09dximdk3w37kx1qn-stdenv-linux
  /nix/store/w8d6aji611mfzxfgm8a6zqnp0k8xd577-gnumake-4.3
copying path '/nix/store/51zlypw5hnf1b9lg56vlgfwla5zq1s9w-bash-interactive-5.1-p16-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/w8d6aji611mfzxfgm8a6zqnp0k8xd577-gnumake-4.3' from 'https://cache.nixos.org'...
copying path '/nix/store/viwmk7z6fxrd1xc09dximdk3w37kx1qn-stdenv-linux' from 'https://cache.nixos.org'...
 - system: `"x86_64-linux"`
 - host os: `Linux 5.15.63, NixOS, 22.05 (Quokka), 22.05.2751.f11e12ac6af`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.8.1`
 - channels(root): `"expidus, nixos-22.05"`
 - channels(ross): `"expidus"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/189550
