From: "caleb" <caleb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: postgresql_14 (Darwin)
Date: Thu, 13 Apr 2023 13:57:36 +0000
Message-ID: <226019@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/226019
X-GitHub-Login: caleb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Steps To Reproduce

Steps to reproduce the behavior (see below for the flake file I used):
1. nix build .#postgresql_14

This is the output:

```
error: output '/nix/store/jczr2y9mbk37wkp0dp78fy6zgcnfxrrz-postgresql-14.7' is not allowed to refer to the following paths:
         /nix/store/sl7pzkg7jy7wxjkpsd1r89pvi1bk7aha-clang-wrapper-11.1.0
```


### Build log
The log is empty:

```
$ nix log /nix/store/jczr2y9mbk37wkp0dp78fy6zgcnfxrrz-postgresql-14.7
```

### Additional context

My previous staging update was from March 17th (commit #7105890faf43d40b0cd15840fb85e0c9fe5ecdbd) and everything worked correctly, though I believe all of the packages were pulled from cachix.

Here is the flake.nix file I used:

```nix
{
  description = "A very basic flake";

  inputs = {
    nixpkgs = {
      url = "github:NixOS/nixpkgs/staging";
    };
  };

  outputs = { self, nixpkgs }: {
    packages.aarch64-darwin.postgresql_14 = nixpkgs.legacyPackages.aarch64-darwin.postgresql_14;
  };
}
```

### Notify maintainers

@Ma27 

### Metadata

```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"aarch64-darwin"`
 - host os: `Darwin 22.4.0, macOS 13.3.1`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.13.3`
 - channels(root): `"nixpkgs"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixpkgs`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/226019
