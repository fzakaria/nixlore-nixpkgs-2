From: "epigramengineer" <epigramengineer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: RLS hangs during install
Date: Mon, 20 Jul 2020 03:50:16 +0000
Message-ID: <93499@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/93499
X-GitHub-Login: epigramengineer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
`rls` hangs indefinitely when installing

**To Reproduce**
Steps to reproduce the behavior:
```
❯ nix-env -i rls
....
   Compiling cargo v0.45.1 (/build/rustc-1.44.1-src/src/tools/cargo)
    Finished release [optimized] target(s) in 7m 03s
/build/rustc-1.44.1-src
running tests
no Makefile or custom buildPhase, doing nothing
installing
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/fa4hvsckbjq80dhck6lxmwgx3waxjck1-rls-1.44.1
shrinking /nix/store/fa4hvsckbjq80dhck6lxmwgx3waxjck1-rls-1.44.1/bin/.rls-wrapped
strip is /nix/store/h4v5qdxlmnh7xfpl7pwzrs8js7220bz2-binutils-2.31.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/fa4hvsckbjq80dhck6lxmwgx3waxjck1-rls-1.44.1/bin
patching script interpreter paths in /nix/store/fa4hvsckbjq80dhck6lxmwgx3waxjck1-rls-1.44.1
checking for references to /build/ in /nix/store/fa4hvsckbjq80dhck6lxmwgx3waxjck1-rls-1.44.1...
running install tests
/build/rustc-1.44.1-src/src/tools/rls /build/rustc-1.44.1-src
Running cargo test --release --target x86_64-unknown-linux-gnu --frozen --
    Blocking waiting for file lock on build directory
```
**Expected behavior**
Not to block waiting for lock on build directory indefinitely (30+ minutes).

**Notify maintainers**
@symphorien

**Metadata**
```
❯ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"` - host os: `Linux 5.4.43, NixOS, 20.03.2015.e7752db2fb6 (Markhor)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.5`
 - channels(root): `"nixos-20.03.2015.e7752db2fb6"` - channels(<user>): `"nixpkgs-20.09pre235189.d7e20ee25ed"`
 - nixpkgs: `/home/<user>/.nix-defexpr/channels/nixpkgs`
```
Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute:
# a list of nixos modules affected by the problem
module:
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/93499
