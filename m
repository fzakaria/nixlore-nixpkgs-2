From: "Occhioverde" <Occhioverde@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: RustDesk build panics at "could not find system library 'xi'"
Date: Wed, 26 Oct 2022 21:42:51 +0000
Message-ID: <197977@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/197977
X-GitHub-Login: Occhioverde
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Steps To Reproduce
Steps to reproduce the behavior:
1. Add `pkgs.rustdesk` to your `home.packages` in Home Manager or in your `environment.systemPackages` in NixOS module
2. Run `home-manager switch` or `nixos-rebuild switch`
3. See the error in log

### Build log
```console
❯ home-manager switch
error: builder for '/nix/store/nkhzbg9m85vphpv8i075rxkhfv9d0m18-rustdesk-1.1.9.drv' failed with exit code 101;
       last 10 log lines:
       >   --- stderr
       >   thread 'main' panicked at 'called `Result::unwrap()` on an `Err` value: `"pkg-config" "--libs" "--cflags" "xi" "xi >= 1.7"` did not exit successfully: exit status: 1
       >   error: could not find system library 'xi' required by the 'x11' crate
       >
       >   --- stderr
       >   Package file '/nix/store/zxld20wh65ca5aazxv3hwzm3saqskr4a-libXi-1.8-dev/lib/pkgconfig/xi.pc' appears to be empty
       >   Package 'xi' has no Name: field
       >   ', /build/rustdesk-1.1.9-vendor.tar.gz/x11/build.rs:40:14
       >   note: run with `RUST_BACKTRACE=1` environment variable to display a backtrace
       > warning: build failed, waiting for other jobs to finish...
       For full logs, run 'nix log /nix/store/nkhzbg9m85vphpv8i075rxkhfv9d0m18-rustdesk-1.1.9.drv'.
error: 1 dependencies of derivation '/nix/store/flnx4xkr3fg3d2bhkx45ww407hki2fwc-home-manager-path.drv' failed to build
error: 1 dependencies of derivation '/nix/store/qxlzx5bb8zlqw99jaf18qbfzdm3ds5zf-man-paths.drv' failed to build
error: 1 dependencies of derivation '/nix/store/k6mnc9zsz04ni84mlbfqpnx5g17c7jw5-rustdesk-1.1.9-fish-completions.drv' failed to build
error: 1 dependencies of derivation '/nix/store/4iascx8n2d6bflym4866gg3jx1kq89jf-home-manager-generation.drv' failed to build
```
### Additional context
The Home Manager Nix Flake is locked on Nixpkgs Unstable rev. f994293d1eb8812f032e8919e10a594567cf6ef7

It may be worthwhile to point out that my system is currently running on a Wayland composer and that X11 is only present as XWayland.

### Notify maintainers

@Leixb

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
root@Ricky-First-Laptop /e/nixos# nix-info -m
 - system: `"x86_64-linux"`
 - host os: `Linux 5.19.12-zen1, NixOS, 22.11 (Raccoon), 22.11.20221013.ba187fb`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.11.0`
 - channels(root): `"nixos-22.05"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/197977
