From: "holymonson" <holymonson@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: coreutils on darwin
Date: Sun, 08 Oct 2023 08:15:20 +0000
Message-ID: <259731@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/259731
X-GitHub-Login: holymonson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Steps To Reproduce

Steps to reproduce the behavior:
1. git checkout a680950c8828624ddc71aadcf1e0ca20db544836
2. nix-env -f ../nixpkgs -u --dry-run  -v --show-trace

### Build log
```
...
evaluating file '/Users/monson/Projects/nixpkgs/pkgs/development/compilers/mlton/meta.nix'
evaluating file '/Users/monson/Projects/nixpkgs/pkgs/applications/editors/texmacs/common.nix'
evaluating file '/Users/monson/Projects/nixpkgs/pkgs/games/quake2/yquake2/games.nix'
error:
       … while trying to find an upgrade for 'coreutils-9.3'

       … while calling the 'getAttr' builtin

         at /builtin/derivation.nix:19:19: (source not available)

       … while calling the 'derivationStrict' builtin

         at /builtin/derivation.nix:9:12: (source not available)

       … while evaluating derivation 'coreutils-9.4'
         whose name attribute is located at /Users/monson/Projects/nixpkgs/pkgs/os-specific/linux/minimal-bootstrap/bash/2.nix:81:14

       … while evaluating attribute 'PATH' of derivation 'coreutils-9.4'

         at /Users/monson/Projects/nixpkgs/pkgs/os-specific/linux/minimal-bootstrap/bash/2.nix:93:7:

           92|       SHELL = "${bash_2_05}/bin/bash";
           93|       PATH = lib.makeBinPath ((env.nativeBuildInputs or []) ++ [
             |       ^
           94|         bash_2_05

       … from call site

         at /Users/monson/Projects/nixpkgs/pkgs/os-specific/linux/minimal-bootstrap/bash/2.nix:93:14:

           92|       SHELL = "${bash_2_05}/bin/bash";
           93|       PATH = lib.makeBinPath ((env.nativeBuildInputs or []) ++ [
             |              ^
           94|         bash_2_05

       … while calling 'makeSearchPathOutput'

         at /Users/monson/Projects/nixpkgs/lib/strings.nix:182:5:

          181|     # List of packages
          182|     pkgs: makeSearchPath subDir (map (lib.getOutput output) pkgs);
             |     ^
          183|

       … from call site

         at /Users/monson/Projects/nixpkgs/lib/strings.nix:182:11:

          181|     # List of packages
          182|     pkgs: makeSearchPath subDir (map (lib.getOutput output) pkgs);
             |           ^
          183|

       … while calling 'makeSearchPath'

         at /Users/monson/Projects/nixpkgs/lib/strings.nix:162:5:

          161|     # List of base paths
          162|     paths:
             |     ^
          163|     concatStringsSep ":" (map (path: path + "/" + subDir) (filter (x: x != null) paths));

       … while calling anonymous lambda

         at /Users/monson/Projects/nixpkgs/lib/strings.nix:163:32:

          162|     paths:
          163|     concatStringsSep ":" (map (path: path + "/" + subDir) (filter (x: x != null) paths));
             |                                ^
          164|

       … from call site

         at /Users/monson/Projects/nixpkgs/pkgs/stdenv/generic/check-meta.nix:449:16:

          448|         {
          449|           no = handleEvalIssue { inherit meta attrs; } { inherit (validity) reason errormsg; };
             |                ^
          450|           warn = handleEvalWarning { inherit meta attrs; } { inherit (validity) reason errormsg; };

       … while calling 'handleEvalIssue'

         at /Users/monson/Projects/nixpkgs/pkgs/stdenv/generic/check-meta.nix:226:38:

          225|
          226|   handleEvalIssue = { meta, attrs }: { reason , errormsg ? "" }:
             |                                      ^
          227|     let

       error: Package ‘tinycc-musl-unstable-2023-04-20-compiler’ in «unknown-file» is not available on the requested hostPlatform:
         hostPlatform.config = "x86_64-apple-darwin"
         package.meta.platforms = [
           "i686-linux"
         ]
         package.meta.badPlatforms = [ ]
       , refusing to evaluate.

       a) To temporarily allow packages that are unsupported for this system, you can use an environment variable
          for a single invocation of the nix tools.

            $ export NIXPKGS_ALLOW_UNSUPPORTED_SYSTEM=1

        Note: For `nix shell`, `nix build`, `nix develop` or any other Nix 2.4+
        (Flake) command, `--impure` must be passed in order to read this
        environment variable.

       b) For `nixos-rebuild` you can set
         { nixpkgs.config.allowUnsupportedSystem = true; }
       in configuration.nix to override this.

       c) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
         { allowUnsupportedSystem = true; }
       to ~/.config/nixpkgs/config.nix.

```
### Additional context

I installed coreutils-9.3 on macos, but failed to evaluate nixpkgs recently.  Via `git bisact` it seems should blame a680950c8828624ddc71aadcf1e0ca20db544836 #257559 .

### Notify maintainers

@emilytrau @Ericson2314

### Metadata

Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-darwin"`
 - host os: `Darwin 21.6.0, macOS 10.16`
 - multi-user?: `no`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.18.1`
 - channels(monson): `"nixpkgs"`
 - nixpkgs: `/Users/monson/.nix-defexpr/channels/nixpkgs`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/259731
