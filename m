From: "cdepillabout" <cdepillabout@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: tests.haskell-shellFor no longer works
Date: Fri, 31 Jul 2020 02:19:06 +0000
Message-ID: <94274@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/94274
X-GitHub-Login: cdepillabout
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**

The `tests.haskell-shellFor` test no longer works for some reason.

**To Reproduce**
```console
$ cd nixpkgs/
$ git fetch
$ git checkout origin/master
$ git rev-parse HEAD
ed1423b03c56bca052f6c9fc23c97e562faeecc4
$ nix-build -A tests.haskell-shellFor
these derivations will be built:
  /nix/store/ym5pc949wdndgq52az4sv4qx0i597fkq-ghc-shell-for-packages-0.drv
building '/nix/store/ym5pc949wdndgq52az4sv4qx0i597fkq-ghc-shell-for-packages-0.drv'...
unpacking sources
building
Project settings changed, reconfiguring...
creating /build/scratch/dist-newstyle
creating /build/scratch/dist-newstyle/cache
this build was affected by the following (project) config files:
- /build/scratch/cabal.project
Compiler settings changed, reconfiguring...
/nix/store/2m84ryr05k56j9pmd9r9yj8q08wn0qsd-ghc-8.8.4-with-packages/bin/ghc --numeric-version
looking for tool ghc-pkg near compiler in
/nix/store/2m84ryr05k56j9pmd9r9yj8q08wn0qsd-ghc-8.8.4-with-packages/bin
found ghc-pkg in
/nix/store/2m84ryr05k56j9pmd9r9yj8q08wn0qsd-ghc-8.8.4-with-packages/bin/ghc-pkg
/nix/store/2m84ryr05k56j9pmd9r9yj8q08wn0qsd-ghc-8.8.4-with-packages/bin/ghc-pkg --version
/nix/store/2m84ryr05k56j9pmd9r9yj8q08wn0qsd-ghc-8.8.4-with-packages/bin/ghc --supported-languages
/nix/store/2m84ryr05k56j9pmd9r9yj8q08wn0qsd-ghc-8.8.4-with-packages/bin/ghc --info
/nix/store/2m84ryr05k56j9pmd9r9yj8q08wn0qsd-ghc-8.8.4-with-packages/bin/ghc --print-global-package-db -O0 -j8
Warning: No remote package servers have been specified. Usually you would have
one specified in the config file.
Failed to query pkg-config, Cabal will continue without solving for pkg-config
constraints: Cannot find pkg-config program
Resolving dependencies...
CallStack (from HasCallStack):
  die', called at ./Distribution/Client/ProjectPlanning.hs:579:42 in main:Distribution.Client.ProjectPlanning
cabal: Could not resolve dependencies:
[__0] trying: constraints-extras-0.3.0.2 (user goal)
[__1] next goal: constraints (dependency of constraints-extras)
[__1] rejecting: constraints-0.12/installed-2Dwl73v5pgmEFTnCKGsW01 (conflict:
constraints-extras => constraints>=0.9 && <0.12)
[__1] fail (backjumping, conflict set: constraints, constraints-extras)
After searching the rest of the dependency tree exhaustively, these were the
goals I've had most trouble fulfilling: constraints-extras (3), constraints
(2)

builder for '/nix/store/ym5pc949wdndgq52az4sv4qx0i597fkq-ghc-shell-for-packages-0.drv' failed with exit code 1
```
It looks like there are two possible errors.  The first one being `pkg-config` related:
```
Failed to query pkg-config, Cabal will continue without solving for pkg-config
constraints: Cannot find pkg-config program
```
As an aside, I tried to add `pkg-config` to `nativeBuildInputs`, but then I got the following error:
```
/nix/store/fmb2vjj17psinniicza63vq83s2d2xh7-pkg-config-wrapper-0.29.2/bin/pkg-config --version
/nix/store/fmb2vjj17psinniicza63vq83s2d2xh7-pkg-config-wrapper-0.29.2/bin/pkg-config --variable pc_path pkg-config
/nix/store/fmb2vjj17psinniicza63vq83s2d2xh7-pkg-config-wrapper-0.29.2/bin/pkg-config --version
/nix/store/fmb2vjj17psinniicza63vq83s2d2xh7-pkg-config-wrapper-0.29.2/bin/pkg-config --list-all
/nix/store/fmb2vjj17psinniicza63vq83s2d2xh7-pkg-config-wrapper-0.29.2/bin/pkg-config --modversion
Failed to query pkg-config, Cabal will continue without solving for pkg-config
constraints: dieVerbatim: user error (CallStack (from HasCallStack):
die', called at ./Distribution/Simple/Program/Run.hs:160:7 in
Cabal-3.2.0.0-EIYUfVUj3KbLn4WB8u4ZOv:Distribution.Simple.Program.Run
getProgramInvocationOutput, called at ./Distribution/Simple/Program.hs:152:3
in Cabal-3.2.0.0-EIYUfVUj3KbLn4WB8u4ZOv:Distribution.Simple.Program
getProgramOutput, called at ./Distribution/Solver/Types/PkgConfigDb.hs:68:34
in main:Distribution.Solver.Types.PkgConfigDb
cabal:
'/nix/store/fmb2vjj17psinniicza63vq83s2d2xh7-pkg-config-wrapper-0.29.2/bin/pkg-config'
exited with an error:
Must specify package names on the command line
)
```
The problem here appears to be that `pkg-config --modversion` is called, but you are required to add package names to this call.

The second original problem is the following:
```
cabal: Could not resolve dependencies:
[__0] trying: constraints-extras-0.3.0.2 (user goal)
[__1] next goal: constraints (dependency of constraints-extras)
[__1] rejecting: constraints-0.12/installed-2Dwl73v5pgmEFTnCKGsW01 (conflict:
constraints-extras => constraints>=0.9 && <0.12)
[__1] fail (backjumping, conflict set: constraints, constraints-extras)
After searching the rest of the dependency tree exhaustively, these were the
goals I've had most trouble fulfilling: constraints-extras (3), constraints
(2)
```
I'm not sure if this is caused because of the `pkg-config` problem, or if it is a problem with `constraints-extras-0.3.0.2` requiring `constraints>=0.9 && <0.12`, but we have `constraints-0.12/installed-2Dwl73v5pgmEFTnCKGsW01` for some reason.  However, I don't know where this `constraints-0.12` could be coming from.

**Notify maintainers**

cc @Ericson2314 and @peti (and maybe @matthewbauer helped with the PR that added this?)

**Metadata**
 - system: `"x86_64-linux"`
 - host os: `Linux 5.4.50, NixOS, 20.03.2425.9a3e34ae601 (Markhor)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.6`
 - channels(root): `"nixos-20.03.2425.9a3e34ae601"`
 - channels(illabout): `"unstable-20.09pre232864.55668eb671b"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute: tests.haskell-shellFor
# a list of nixos modules affected by the problem
module:
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/94274
