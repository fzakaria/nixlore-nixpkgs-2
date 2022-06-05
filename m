From: "pwaller" <pwaller@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] stdenv.mkDerivation: overlay style overridable recursive attributes
Date: Sun, 05 Jun 2022 10:41:57 +0000
Message-ID: <119942.c1146781714@nixpkgs.nixlore.dev>
In-Reply-To: <119942@nixpkgs.nixlore.dev>
References: <119942@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119942#issuecomment-1146781714
X-GitHub-Login: pwaller
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I hope this is an appropriate place for this message, apologies if not, but I bisected a failure to a commit which landed in this PR @roberth:
```
nix eval nixpkgs#pkgsStatic.hello
error: value is a function while a set was expected
```
Click to expand `nix eval --show-trace` output
```
error: value is a function while a set was expected

       … while evaluating 'makeOverlayable'

       at /nix/store/s28b3ax44gni5sm97sacyn67pw8f03g7-source/pkgs/stdenv/generic/make-derivation.nix:14:5:

           13|   makeOverlayable = mkDerivationSimple: # TODO(@robert): turn mkDerivationSimple into let binding.
           14|     fnOrAttrs:
             |     ^
           15|       if builtins.isFunction fnOrAttrs

       … from call site

       at /nix/store/s28b3ax44gni5sm97sacyn67pw8f03g7-source/pkgs/stdenv/adapters.nix:24:5:

           23|   extendMkDerivationArgs = old: f: withOldMkDerivation old (_: mkDerivationSuper: args:
           24|     mkDerivationSuper (args // f args));
             |     ^
           25|

       … while evaluating anonymous lambda

       at /nix/store/s28b3ax44gni5sm97sacyn67pw8f03g7-source/pkgs/stdenv/adapters.nix:23:83:

           22|   # Wrap the original `mkDerivation` providing extra args to it.
           23|   extendMkDerivationArgs = old: f: withOldMkDerivation old (_: mkDerivationSuper: args:
             |                                                                                   ^
           24|     mkDerivationSuper (args // f args));

       … from call site

       at /nix/store/s28b3ax44gni5sm97sacyn67pw8f03g7-source/pkgs/stdenv/adapters.nix:24:5:

           23|   extendMkDerivationArgs = old: f: withOldMkDerivation old (_: mkDerivationSuper: args:
           24|     mkDerivationSuper (args // f args));
             |     ^
           25|

       … while evaluating anonymous lambda

       at /nix/store/s28b3ax44gni5sm97sacyn67pw8f03g7-source/pkgs/stdenv/adapters.nix:23:83:

           22|   # Wrap the original `mkDerivation` providing extra args to it.
           23|   extendMkDerivationArgs = old: f: withOldMkDerivation old (_: mkDerivationSuper: args:
             |                                                                                   ^
           24|     mkDerivationSuper (args // f args));

       … from call site

       at /nix/store/s28b3ax44gni5sm97sacyn67pw8f03g7-source/pkgs/stdenv/adapters.nix:63:12:

           62|       then throw "Cannot build fully static binaries on Darwin/macOS"
           63|       else mkDerivationSuper (args // {
             |            ^
           64|         NIX_CFLAGS_LINK = toString (args.NIX_CFLAGS_LINK or "") + " -static";

       … while evaluating anonymous lambda

       at /nix/store/s28b3ax44gni5sm97sacyn67pw8f03g7-source/pkgs/stdenv/adapters.nix:60:84:

           59|     stdenv0.override (old: {
           60|       mkDerivationFromStdenv = withOldMkDerivation old (stdenv: mkDerivationSuper: args:
             |                                                                                    ^
           61|       if stdenv.hostPlatform.isDarwin

       … from call site

       at /nix/store/s28b3ax44gni5sm97sacyn67pw8f03g7-source/pkgs/applications/misc/hello/default.nix:10:1:

            9|
           10| stdenv.mkDerivation (self: {
             | ^
           11|   pname = "hello";

       … while evaluating anonymous lambda

       at /nix/store/s28b3ax44gni5sm97sacyn67pw8f03g7-source/pkgs/applications/misc/hello/default.nix:1:1:

            1| { lib
             | ^
            2| , runCommand

       … from call site

       at /nix/store/s28b3ax44gni5sm97sacyn67pw8f03g7-source/lib/customisation.nix:69:16:

           68|     let
           69|       result = f origArgs;
             |                ^
           70|

       … while evaluating 'makeOverridable'

       at /nix/store/s28b3ax44gni5sm97sacyn67pw8f03g7-source/lib/customisation.nix:67:24:

           66|   */
           67|   makeOverridable = f: origArgs:
             |                        ^
           68|     let

       … from call site

       at /nix/store/s28b3ax44gni5sm97sacyn67pw8f03g7-source/lib/customisation.nix:168:34:

          167|
          168|     in if missingArgs == [] then makeOverridable f allArgs else throw error;
             |                                  ^
          169|

       … while evaluating 'callPackageWith'

       at /nix/store/s28b3ax44gni5sm97sacyn67pw8f03g7-source/lib/customisation.nix:117:35:

          116|   */
          117|   callPackageWith = autoArgs: fn: args:
             |                                   ^
          118|     let

       … from call site

       at /nix/store/s28b3ax44gni5sm97sacyn67pw8f03g7-source/pkgs/top-level/all-packages.nix:26881:11:

        26880|
        26881|   hello = callPackage ../applications/misc/hello { };
             |           ^
        26882|
```
The commit at which it becomes broken is https://github.com/NixOS/nixpkgs/pull/119942/commits/2afc03a084cf736cc76f629a45a720c3c44eb27d

This example appears in various docs which describe how to use pkgsStatic.

~As an aside, as a new user of nixos-22.05 (nix v2.8) I can't see an easy way to comprehend where the error is being generated. nix eval doesn't appear to have a --trace option. A naive reading of the error message appears to suggest that 'hello' itself is a function where a set was expected, but I don't believe that is the case~ (edit: ah, it's `--show-trace` which doesn't appear in `nix eval --help`'s manpage).
