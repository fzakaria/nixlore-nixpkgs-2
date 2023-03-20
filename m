From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mir: 2.12.1 -> 2.13.0
Date: Mon, 20 Mar 2023 17:18:00 +0000
Message-ID: <222213.c1476637265@nixpkgs.nixlore.dev>
In-Reply-To: <222213@nixpkgs.nixlore.dev>
References: <222213@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/222213#issuecomment-1476637265
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
-- Checking for module 'wayland-eglstream'
--   Found wayland-eglstream, version 1.1.11

...

CMake Error in src/platforms/eglstream-kms/server/CMakeLists.txt:
  Imported target "PkgConfig::WAYLAND_EGLSTREAM" includes non-existent path

    "/nix/store/ccq99g0bgd45zp625drrpf7n9l7sdpvc-egl-wayland-1.1.11-dev/include"

  in its INTERFACE_INCLUDE_DIRECTORIES.  Possible reasons include:

  * The path was deleted, renamed, or moved to another location.

  * An install or uninstall procedure did not complete successfully.

  * The installation package was faulty and references files it does not
  provide.
```

So

- `egl-wayland`'s `wayland-eglstream.pc` has an `includedir` variable and includes it in its `Cflags`
- `egl-wayland` doesn't actually install any headers though
- CMake sees this discrepancy, and complains about it

1. Is the `includedir` a mistake? In which case, we should remove the `includedir` & `Cflags`.
2. Is `egl-wayland` supposed to install some headers but doesn't? In which case, we should fix the install.
3. Is it trying to point at `eglexternalplatform`'s includes? In which case, we should do the same thing as 1. + revert the second half of this patching to propagate the dependency again.
https://github.com/NixOS/nixpkgs/blob/1603d11595a232205f03d46e635d919d1e1ec5b9/pkgs/development/libraries/egl-wayland/default.nix#L76-L81
