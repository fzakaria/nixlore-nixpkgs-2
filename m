From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] eiwd: init at 2.8-1
Date: Fri, 03 Nov 2023 07:12:20 +0000
Message-ID: <208844.rc1381221845@nixpkgs.nixlore.dev>
In-Reply-To: <208844.rc1381145460@nixpkgs.nixlore.dev>
References: <208844@nixpkgs.nixlore.dev> <208844.rc1381145460@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/208844#discussion_r1381221845
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ei/eiwd/package.nix b/pkgs/by-name/ei/eiwd/package.nix
> @@ -0,0 +1,85 @@
> [...]
> +    fetchSubmodules = true;
> +  };
> +
> +  outputs = [
> +    "out" "doc"
> +  ] ++ lib.optionals enableManpages [
> +    "man"
> +  ] ++ lib.optionals finalAttrs.doCheck [

Yeah but not for `outputs`.  `mkDerivation` is extra-strict in those.  Go ahead try your suggestion; you'll get this:

<pre>
$ nix-instantiate . -A eiwd
error:
       … while calling a functor (an attribute set with a '__functor' attribute)

         at /git/pr/eiwd/init/lib/customisation.nix:174:34:

          173|
          174|     in if missingArgs == [] then makeOverridable f allArgs else abort error;
             |                                  ^
          175|

       … while evaluating a branch condition

         at /git/pr/eiwd/init/lib/customisation.nix:86:7:

           85|     in
           86|       if builtins.isAttrs result then
             |       ^
           87|         result // {

       (stack trace truncated; use '--show-trace' to show the full trace)

       error: infinite recursion encountered

       at «none»:0: (source not available)
nix@moore:/git/pr/eiwd/init$ nix-instantiate . -A eiwd --show-trace
error:
       … while calling '_internalCallByNamePackageFile'

         at /git/pr/eiwd/init/pkgs/top-level/by-name-overlay.nix:55:36:

           54|   # Because at that point the code in ./stage.nix can be changed to not allow definitions in `all-packages.nix` to override ones from `pkgs/by-name` anymore and throw an error if that happens instead.
           55|   _internalCallByNamePackageFile = file: self.callPackage file { };
             |                                    ^
           56| }

       … from call site

         at /git/pr/eiwd/init/pkgs/top-level/by-name-overlay.nix:55:42:

           54|   # Because at that point the code in ./stage.nix can be changed to not allow definitions in `all-packages.nix` to override ones from `pkgs/by-name` anymore and throw an error if that happens instead.
           55|   _internalCallByNamePackageFile = file: self.callPackage file { };
             |                                          ^
           56| }

       … while calling 'callPackageWith'

         at /git/pr/eiwd/init/lib/customisation.nix:123:35:

          122|   */
          123|   callPackageWith = autoArgs: fn: args:
             |                                   ^
          124|     let

       … from call site

         at /git/pr/eiwd/init/lib/trivial.nix:430:7:

          429|     { # TODO: Should we add call-time "type" checking like built in?
          430|       __functor = self: f;
             |       ^
          431|       __functionArgs = args;

       … while calling anonymous lambda

         at /git/pr/eiwd/init/lib/customisation.nix:73:6:

           72|   makeOverridable = f: lib.setFunctionArgs
           73|     (origArgs: let
             |      ^
           74|       result = f origArgs;

       … from call site

         at /git/pr/eiwd/init/lib/customisation.nix:74:16:

           73|     (origArgs: let
           74|       result = f origArgs;
             |                ^
           75|

       … while calling anonymous lambda

         at /git/pr/eiwd/init/pkgs/by-name/ei/eiwd/package.nix:1:1:

            1| { lib
             | ^
            2| , stdenv

       … from call site

         at /git/pr/eiwd/init/pkgs/by-name/ei/eiwd/package.nix:12:1:

           11|
           12| stdenv.mkDerivation (finalAttrs: {
             | ^
           13|   pname = "eiwd";

       … while calling anonymous lambda

         at /git/pr/eiwd/init/pkgs/stdenv/generic/make-derivation.nix:548:3:

          547| in
          548|   fnOrAttrs:
             |   ^
          549|     if builtins.isFunction fnOrAttrs

       … from call site

         at /git/pr/eiwd/init/pkgs/stdenv/generic/make-derivation.nix:550:10:

          549|     if builtins.isFunction fnOrAttrs
          550|     then makeDerivationExtensible fnOrAttrs
             |          ^
          551|     else makeDerivationExtensibleConst fnOrAttrs

       … while calling 'makeDerivationExtensible'

         at /git/pr/eiwd/init/pkgs/stdenv/generic/make-derivation.nix:14:30:

           13|   # Based off lib.makeExtensible, with modifications:
           14|   makeDerivationExtensible = rattrs:
             |                              ^
           15|     let

       … from call site

         at /git/pr/eiwd/init/pkgs/stdenv/generic/make-derivation.nix:47:9:

           46|       finalPackage =
           47|         mkDerivationSimple overrideAttrs args;
             |         ^
           48|

       … while calling 'mkDerivationSimple'

         at /git/pr/eiwd/init/pkgs/stdenv/generic/make-derivation.nix:81:1:

           80| #   Explanation about derivations in general
           81| {
             | ^
           82|

       … from call site

         at /git/pr/eiwd/init/pkgs/stdenv/generic/make-derivation.nix:496:1:

          495|
          496| lib.extendDerivation
             | ^
          497|   validity.handled

       … while calling 'extendDerivation'

         at /git/pr/eiwd/init/lib/customisation.nix:197:43:

          196|      the derivation itself and check a given condition when evaluating. */
          197|   extendDerivation = condition: passthru: drv:
             |                                           ^
          198|     let

       … from call site

         at /git/pr/eiwd/init/pkgs/stdenv/generic/make-derivation.nix:545:4:

          544|    passthru)
          545|   (derivation (derivationArg // lib.optionalAttrs envIsExportable checkedEnv));
             |    ^
          546|

       … while calling anonymous lambda

         at /builtin/derivation.nix:5:1: (source not available)

       … from call site

         at /git/pr/eiwd/init/pkgs/by-name/ei/eiwd/package.nix:28:8:

           27|     "man"
           28|   ] ++ lib.optionals finalAttrs.finalPackage.doCheck [
             |        ^
           29|     "test"

       … while calling 'optionals'

         at /git/pr/eiwd/init/lib/lists.nix:375:5:

          374|     # List to return if condition is true
          375|     elems: if cond then elems else [];
             |     ^
          376|

       error: infinite recursion encountered

       at «none»:0: (source not available)
</pre>
