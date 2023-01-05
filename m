From: "jimeh" <jimeh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Cannot install `libgccjit` package with other `lib*` packages
Date: Thu, 05 Jan 2023 01:33:31 +0000
Message-ID: <209123@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/209123
X-GitHub-Login: jimeh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

When attempting to install `libgccjit` together with other packages which also expose a lib folder, it fails with the following error:

```
building '/nix/store/g70y4nsa5vnqvh7x4cyx34dkdcb94zm7-user-environment.drv'...
error: getting status of '/nix/store/pqw86x8scj90510hgdf3arja243bcmav-libgccjit-11.3.0/lib/lib': Too many levels of symbolic links
error: builder for '/nix/store/g70y4nsa5vnqvh7x4cyx34dkdcb94zm7-user-environment.drv' failed with exit code 1;
       last 1 log lines:
       > error: getting status of '/nix/store/pqw86x8scj90510hgdf3arja243bcmav-libgccjit-11.3.0/lib/lib': Too many levels of symbolic links
       For full logs, run 'nix log /nix/store/g70y4nsa5vnqvh7x4cyx34dkdcb94zm7-user-environment.drv'.
```

The full log doesn't provide any more details:

```console
$ nix log /nix/store/g70y4nsa5vnqvh7x4cyx34dkdcb94zm7-user-environment.drv
error: getting status of '/nix/store/pqw86x8scj90510hgdf3arja243bcmav-libgccjit-11.3.0/lib/lib': Too many levels of symbolic links
```

It looks like the issue is that `lib/lib` in the `libgccjit` package is a relative symlink to itself:

```console
$ ls -lah /nix/store/pqw86x8scj90510hgdf3arja243bcmav-libgccjit-11.3.0/lib/lib
lrwxr-xr-x  1 root  nixbld     3B Jan  1  1970 /nix/store/pqw86x8scj90510hgdf3arja243bcmav-libgccjit-11.3.0/lib/lib -> lib
```

### Steps To Reproduce

1. Start with a empty profile, or uninstall all packages with `nix-env -e '.*'`
2. Install `libgccjit` together with `libpng`, `librsvg`, or `jansson`. For example:
   ```
   nix-env -iA nixpkgs.libgccjit nixpkgs.libpng
   ```
3. Watch the libgccjit symlink error be printed.
4. Install just `libgccjit`, and the installation succeeds:
   ```
   nix-env -iA nixpkgs.libgccjit
   ``` 
5. Then attempt to install any of `libpng`, `librsvg`, `jansson`, or other lib packages. For example: 
   ```
   nix-env -iA nixpkgs.jansson
   ```
6. Watch the libgccjit symlink error be printed.

### Expected behavior

To be able to install `libgccjit` together with other lib packages.

### Additional context

```console
$ nix-channel --list
nixpkgs https://nixos.org/channels/nixpkgs-unstable
```

### Metadata

```console
$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-darwin"`
 - host os: `Darwin 22.2.0, macOS 10.16`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.12.0`
 - channels(root): `"nixpkgs"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixpkgs`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/209123
