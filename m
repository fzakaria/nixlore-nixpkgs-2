From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Mounting a btrfs with LUKS is not working with Flakes
Date: Sun, 14 Feb 2021 20:34:07 +0000
Message-ID: <113152@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/113152
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
I am using a setup of `luks`+`btrfs` (LUKS applied directly to the disk without any partitions). The setup is here: https://github.com/thiagokokada/nix-configs/commit/e1fb3792ee6eba16fec3bc2200abd6243c37084b#diff-089e089cb5879be1e33c6e828a0c290b38b72038e369e2c763aa7df8f7fce220R26-R31

When I try to build my system I get the following error:
```
$ sudo nixos-rebuild switch --show-trace
building the system configuration...
error: --- EvalError ---------------------------------------------------------------------------------------------------------------- nix
builtins.storePath' is not allowed in pure evaluation mode
-------------------------------------------------------------- show-trace ---------------------------------------------------------------
trace: while evaluating the attribute 'passAsFile' of the derivation 'system-path'
at: (7:7) in file: /nix/store/iv5kvpbswff5m4kfsh0x7vaj1g18axls-source/pkgs/build-support/trivial-builders.nix

     6|     stdenv.mkDerivation ({
     7|       name = lib.strings.sanitizeDerivationName name;
      |       ^
     8|       inherit buildCommand;

trace: while evaluating 'check'
at: (256:15) in file: /nix/store/iv5kvpbswff5m4kfsh0x7vaj1g18axls-source/lib/types.nix

   255|       name = "path";
   256|       check = x: isCoercibleToString x && builtins.substring 0 1 (toString x) == "/";
      |               ^
   257|       merge = mergeEqualOption;

trace: from call site
at: (499:22) in file: /nix/store/iv5kvpbswff5m4kfsh0x7vaj1g18axls-source/lib/modules.nix

   498|       if isDefined then
   499|         if all (def: type.check def.value) defsFinal then type.merge loc defsFinal
      |                      ^
   500|         else let firstInvalid = findFirst (def: ! type.check def.value) null defsFinal;

trace: while evaluating anonymous lambda
at: (499:17) in file: /nix/store/iv5kvpbswff5m4kfsh0x7vaj1g18axls-source/lib/modules.nix

   498|       if isDefined then
   499|         if all (def: type.check def.value) defsFinal then type.merge loc defsFinal
      |                 ^
   500|         else let firstInvalid = findFirst (def: ! type.check def.value) null defsFinal;

trace: from call site
at: (499:12) in file: /nix/store/iv5kvpbswff5m4kfsh0x7vaj1g18axls-source/lib/modules.nix

   498|       if isDefined then
   499|         if all (def: type.check def.value) defsFinal then type.merge loc defsFinal
      |            ^
   500|         else let firstInvalid = findFirst (def: ! type.check def.value) null defsFinal;

trace: while evaluating the attribute 'value'
at: (510:27) in file: /nix/store/iv5kvpbswff5m4kfsh0x7vaj1g18axls-source/lib/modules.nix

   509|     optionalValue =
   510|       if isDefined then { value = mergedValue; }
      |                           ^
   511|       else {};

trace: while evaluating anonymous lambda
at: (265:14) in file: /nix/store/iv5kvpbswff5m4kfsh0x7vaj1g18axls-source/lib/types.nix

   264|       merge = loc: defs:
   265|         map (x: x.value) (filter (x: x ? value) (concatLists (imap1 (n: def:
      |              ^
   266|           if isList def.value then

trace: from call site
trace: while evaluating the attribute 'serviceDirectories' of the derivation 'dbus-1'
at: (7:7) in file: /nix/store/iv5kvpbswff5m4kfsh0x7vaj1g18axls-source/pkgs/build-support/trivial-builders.nix

     6|     stdenv.mkDerivation ({
     7|       name = lib.strings.sanitizeDerivationName name;
      |       ^
     8|       inherit buildCommand;

trace: while evaluating 'check'
at: (256:15) in file: /nix/store/iv5kvpbswff5m4kfsh0x7vaj1g18axls-source/lib/types.nix

   255|       name = "path";
   256|       check = x: isCoercibleToString x && builtins.substring 0 1 (toString x) == "/";
      |               ^
   257|       merge = mergeEqualOption;

trace: from call site
at: (499:22) in file: /nix/store/iv5kvpbswff5m4kfsh0x7vaj1g18axls-source/lib/modules.nix

   498|       if isDefined then
   499|         if all (def: type.check def.value) defsFinal then type.merge loc defsFinal
      |                      ^
   500|         else let firstInvalid = findFirst (def: ! type.check def.value) null defsFinal;

trace: while evaluating anonymous lambda
at: (499:17) in file: /nix/store/iv5kvpbswff5m4kfsh0x7vaj1g18axls-source/lib/modules.nix

   498|       if isDefined then
   499|         if all (def: type.check def.value) defsFinal then type.merge loc defsFinal
      |                 ^
   500|         else let firstInvalid = findFirst (def: ! type.check def.value) null defsFinal;

trace: from call site
at: (499:12) in file: /nix/store/iv5kvpbswff5m4kfsh0x7vaj1g18axls-source/lib/modules.nix

   498|       if isDefined then
   499|         if all (def: type.check def.value) defsFinal then type.merge loc defsFinal
      |            ^
   500|         else let firstInvalid = findFirst (def: ! type.check def.value) null defsFinal;

trace: while evaluating the attribute 'mergedValue'
at: (497:5) in file: /nix/store/iv5kvpbswff5m4kfsh0x7vaj1g18axls-source/lib/modules.nix

   496|     # Type-check the remaining definitions, and merge them. Or throw if no definitions.
   497|     mergedValue =
      |     ^
   498|       if isDefined then

trace: while evaluating the option `environment.etc.dbus-1.source':
trace: while evaluating the attribute 'value'
at: (465:9) in file: /nix/store/iv5kvpbswff5m4kfsh0x7vaj1g18axls-source/lib/modules.nix

   464|     in warnDeprecation opt //
   465|       { value = builtins.addErrorContext "while evaluating the option `${showOption loc}':" value;
      |         ^
   466|         inherit (res.defsFinal') highestPrio;

trace: while evaluating anonymous lambda
at: (98:72) in file: /nix/store/iv5kvpbswff5m4kfsh0x7vaj1g18axls-source/lib/modules.nix

    97|           # For definitions that have an associated option
    98|           declaredConfig = mapAttrsRecursiveCond (v: ! isOption v) (_: v: v.value) options;
      |                                                                        ^
    99|

trace: from call site
at: (279:20) in file: /nix/store/iv5kvpbswff5m4kfsh0x7vaj1g18axls-source/lib/attrsets.nix

   278|               then recurse (path ++ [name]) value
   279|               else f (path ++ [name]) value;
      |                    ^
   280|         in mapAttrs g set;

trace: while evaluating 'g'
at: (276:19) in file: /nix/store/iv5kvpbswff5m4kfsh0x7vaj1g18axls-source/lib/attrsets.nix

   275|           g =
   276|             name: value:
      |                   ^
   277|             if isAttrs value && cond value

trace: from call site
trace: while evaluating the attribute 'source'
trace: while evaluating anonymous lambda
at: (20:20) in file: /nix/store/iv5kvpbswff5m4kfsh0x7vaj1g18axls-source/nixos/modules/system/etc/etc.nix

    19|     /* !!! Use toXML. */
    20|     sources = map (x: x.source) etc';
      |                    ^
    21|     targets = map (x: x.target) etc';

trace: from call site
trace: while evaluating the attribute 'sources' of the derivation 'etc'
at: (12:5) in file: /nix/store/iv5kvpbswff5m4kfsh0x7vaj1g18axls-source/nixos/modules/system/etc/etc.nix

    11|   etc = pkgs.stdenvNoCC.mkDerivation {
    12|     name = "etc";
      |     ^
    13|

trace: while evaluating the attribute 'text'
at: (77:38) in file: /nix/store/iv5kvpbswff5m4kfsh0x7vaj1g18axls-source/lib/strings-with-deps.nix

    76|
    77|   stringAfter = deps: text: { inherit text deps; };
      |                                      ^
    78|

trace: while evaluating the attribute 'text'
at: (9:5) in file: /nix/store/iv5kvpbswff5m4kfsh0x7vaj1g18axls-source/nixos/modules/system/activation/activation-script.nix

     8|   addAttributeName = mapAttrs (a: v: v // {
     9|     text = ''
      |     ^
    10|       #### Activation script snippet ${a}:

trace: while evaluating 'id'
at: (14:5) in file: /nix/store/iv5kvpbswff5m4kfsh0x7vaj1g18axls-source/lib/trivial.nix

    13|     # The value to return
    14|     x: x;
      |     ^
    15|

trace: from call site
trace: while evaluating 'textClosureMap'
at: (70:35) in file: /nix/store/iv5kvpbswff5m4kfsh0x7vaj1g18axls-source/lib/strings-with-deps.nix

    69|
    70|   textClosureMap = f: predefined: names:
      |                                   ^
    71|     concatStringsSep "\n" (map f (textClosureList predefined names));

trace: from call site
at: (89:18) in file: /nix/store/iv5kvpbswff5m4kfsh0x7vaj1g18axls-source/nixos/modules/system/activation/activation-script.nix

    88|                 withHeadlines = addAttributeName set';
    89|               in textClosureMap id (withHeadlines) (attrNames withHeadlines)
      |                  ^
    90|             }

trace: while evaluating the attribute 'system.activationScripts.script'
at: (68:9) in file: /nix/store/iv5kvpbswff5m4kfsh0x7vaj1g18axls-source/nixos/modules/system/activation/activation-script.nix

    67|       apply = set: {
    68|         script =
      |         ^
    69|           ''

trace: while evaluating the attribute 'activationScript' of the derivation 'nixos-system-miku-nixos-20.09.20210213.2118cf5'
at: (95:5) in file: /nix/store/iv5kvpbswff5m4kfsh0x7vaj1g18axls-source/nixos/modules/system/activation/top-level.nix

    94|   baseSystem = pkgs.stdenvNoCC.mkDerivation {
    95|     name = "nixos-system-${config.system.name}-${config.system.nixos.label}";
      |     ^
    96|     preferLocalBuild = true;
```
Just changing the in the `hardware-configuration.nix` file from `btrfs` to anything else (`xfs` for example) works, so I think there is some issue with the `btrfs` evaluation?

I also tried to pass `--impure` flag, but this fails with another error of "cannot coerce a list to string".

**To Reproduce**
Steps to reproduce the behavior:
0. Have a Flake-based NixOS setup
1. Create a LUKS without partition, opens it and format as `btrfs`
2. Use `nixos-generate-config` to generate the config
3. Try to rebuild the system

**Expected behavior**
It should work.

**Screenshots**
If applicable, add screenshots to help explain your problem.

**Additional context**
Add any other context about the problem here.

**Notify maintainers**

**Metadata**
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

 - system: `"x86_64-linux"`
 - host os: `Linux 5.4.97, NixOS, 20.09.20210213.2118cf5 (Nightingale)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.4pre20201201_5a6ddb3`
 - nixpkgs: `/nix/store/iv5kvpbswff5m4kfsh0x7vaj1g18axls-source`

Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute:
# a list of nixos modules affected by the problem
module:
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/113152
