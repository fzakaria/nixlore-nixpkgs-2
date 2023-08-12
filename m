From: "blucoat" <blucoat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Many Haskell packages depend on GHC and GCC
Date: Sat, 12 Aug 2023 02:27:05 +0000
Message-ID: <248620@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/248620
X-GitHub-Login: blucoat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
Many ordinary Haskell packages seem to depend on GHC and GCC.  This causes the closure size, even for simple haskell packges, to be huge.  For example, any program that uses the `vector` package has a closure size of, at minimum, 2.6G:
```
$ nix path-info --closure-size --human-readable nixpkgs#haskellPackages.vector
/nix/store/31l730pfbwxyzjqxsydzf4p4j5chszsl-vector-0.12.3.1	   2.6G
```
### Steps To Reproduce
Inspect the closure of your favorite Haskell package:
```
$ nix path-info --recursive nixpkgs#haskellPackages.vector | grep ghc
/nix/store/9mbrmbvi4kqshfmnki68gfrbqmn66grj-ghc-9.2.8-doc
/nix/store/706qlf8yhggnhi6lbzyk4nyf00i5vccb-ghc-9.2.8
```
### Expected behavior
Haskell packages should generally not depend on GHC and GCC.

### Additional context
The haskell.nix folks seem to have run into this issue, or a related one, in the past: <https://github.com/input-output-hk/haskell.nix/issues/829>

### Notify maintainers

@cdepillabout
@expipiplus1
@maralorn
@sternenseemann

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.1.43, NixOS, 23.11 (Tapir), 23.11.20230808.844ffa8`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.15.1`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/248620
