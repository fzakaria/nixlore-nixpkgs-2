From: "jnboehm" <jnboehm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: python310Packages.pytorch-pfn-extras
Date: Fri, 01 Sep 2023 09:42:47 +0000
Message-ID: <252741@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/252741
X-GitHub-Login: jnboehm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Steps To Reproduce
I am trying to install various python programs and one of the packages (`ffcv`) depends on `python310Packages.pytorch-pfn-extras`, which currently fails to build.

I have the following default.nix file:
```nix
{ sources ? import /nix/sources.nix {}
, pkgs ? import sources.nixpkgs {
    config.allowUnfree = true;
}

}:

pkgs.mkShell {
  buildInputs = [
    pkgs.python310Packages.pytorch-pfn-extras
  ];
}

```
Steps to reproduce the behavior:
1. Call `nix-shell` so that it tries to create a shell from the above file.

### Build log
```
[...]
running install tests
no Makefile or custom installCheckPhase, doing nothing
pythonCatchConflictsPhase
/nix/store/q2zpnf017gccs9w9mb0ikdqhkf0k5v82-catch_conflicts.py:1: DeprecationWarning: pkg_resources is deprecated as an API. See https://setuptools.pypa.io/en/latest/pkg_resources.html
  import pkg_resources
Found duplicated packages in closure for dependency 'protobuf':
  protobuf 3.20.3 (/nix/store/p8pi795mf22y33swp8lp26swjj2761kz-python3.10-protobuf-3.20.3/lib/python3.10/site-packages)
  protobuf 4.23.4 (/nix/store/clyrfs1ma3rh138hr8a6kiyrl4ll6qkh-python3.10-protobuf-4.23.4/lib/python3.10/site-packages)

Package duplicates found in closure, see above. Usually this happens if two packages depend on different version of the same dependency.
error: builder for '/nix/store/12j3jg74szxd801hmvmc1j9h5qs89yvf-python3.10-pytorch-pfn-extras-0.6.4.drv' failed with exit code 1
```
### Additional context

What's puzzling to me is that there is not really any dependency on protobuf, hence I am not even sure where the version mismatch comes from and how I could avoid it.

This is the first time that I am trying out Nix, so I don't really know how to debug the problem.  If there is an obvious solution, please let me know.

There is also a newer version available as of now (v0.7.2 was released yesterday, current version on both 23.05 and unstable is v0.6.4).

### Notify maintainers
@samuela

### Metadata

Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
root@system:/tmp/foo# nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 3.10.0-1160.el7.x86_64, Ubuntu, 22.04.3 LTS (Jammy Jellyfish), nobuild`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.17.0`
 - channels(root): `"nixgl, nixos-23.05-23.05"`
 - nixpkgs: `/nix/store/flsqq53kqi52lz73n543wmxz0mbhpb52-source`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/252741
