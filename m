From: "Sintrastes" <Sintrastes@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nix-build fails to build gdal from source on WSL, nixpkgs 22.05
Date: Thu, 27 Oct 2022 22:27:47 +0000
Message-ID: <198161@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/198161
X-GitHub-Login: Sintrastes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit


### Steps To Reproduce

1. Download the [default.nix](https://github.com/NixOS/nixpkgs/blob/master/pkgs/development/libraries/gdal/default.nix) for gdal on the 22.05 tag.
2. Build with `nix-build -E 'with import <nixpkgs> {}; callPackage ./default.nix {}'`

Expected: The package builds successfully.

Actual: The build fails.

### Build log

https://gist.github.com/Sintrastes/912480e075fb7818345f80e4f4ddeebb

### Additional context

I am attempting to build a variant of gdal from source, as the only gdal packages I could find on nixpkgs do not include the java bindings, which I need.

Thus, I downloaded the `default.nix` for building gdal from [here](https://github.com/NixOS/nixpkgs/blob/master/pkgs/development/libraries/gdal/default.nix) on the 22.05 tag (which is the same as the version of nixpkgs I am using), and attempted to modify it to include the java bindings I need.

However, it seems that for some reason I am unable to build this `default.nix` on my machine even without any modifications.

### Notify maintainers

@risicle

### Metadata
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
this path will be fetched (0.00 MiB download, 0.00 MiB unpacked):
  /nix/store/jkv35nzx1nh8g0d5p94k8i4zjg8j8i37-nix-info
copying path '/nix/store/jkv35nzx1nh8g0d5p94k8i4zjg8j8i37-nix-info' from 'https://cache.nixos.org'...
 - system: `"x86_64-linux"`
 - host os: `Linux 5.10.16.3-microsoft-standard-WSL2, Ubuntu, 20.04 LTS (Focal Fossa), nobuild`
 - multi-user?: `no`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.11.1`
 - channels(bedelln): `"nixpkgs-22.05"`
 - nixpkgs: `/home/bedelln/.nix-defexpr/channels/nixpkgs`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/198161
