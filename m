From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] lib.path.subpath.{isValid,normalise}: init
Date: Tue, 13 Dec 2022 00:15:11 +0000
Message-ID: <205190.rc1046540808@nixpkgs.nixlore.dev>
In-Reply-To: <205190.rc1046431458@nixpkgs.nixlore.dev>
References: <205190@nixpkgs.nixlore.dev> <205190.rc1046431458@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/205190#discussion_r1046540808
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/path.nix b/lib/path.nix
> @@ -0,0 +1,172 @@
> [...]
> +      throw "${errorPrefix}:\n    Not a string"
> +    else if value == "" then
> +      throw "${errorPrefix}:\n    The string is empty"
> +    else if substring 0 1 value == "/" then
> +      throw "${errorPrefix}:\n    The string is an absolute path because it starts with `/`"
> +    else if match "(.*/)?\\.\\.(/.*)?" value != null then
> +      # We don't support ".." components, see ./path.md
> +      throw "${errorPrefix}:\n    The string contains a `..` component, which is not allowed in subpaths"

Ah it uses pretty, so that's not the right error.

```
nix-repl> lib.path.subpath.normalise path
error: lib.path.subpath.normalise: Argument /home/user/h/nixpkgs is not a valid subpath string:
           Not a string

nix-repl> lib.path.subpath.normalise lib  
trace: lib.zip is deprecated, use lib.zipAttrsWith instead
trace: lib.crossLists is deprecated, use lib.cartesianProductOfSets instead
trace: Warning: `showVal` is deprecated and will be removed in the next release, please use `traceSeqN`
trace: warning: literalExample is deprecated, use literalExpression instead, or use literalDocBook for a non-Nix description.
trace: warning: lib.mkFixStrictness has no effect and will be removed. It returns its argument unmodified, so you can just remove any calls.
trace: `lib.nixpkgsVersion` is deprecated, use `lib.version` instead!
trace: warning: lib.readPathsFromFile is deprecated, use a list instead
error: stack overflow (possible infinite recursion)

$ nix repl .
nix-repl> lib.path.subpath.normalise haskellPackages                 
error: Package ‘2captcha-0.1.0.0’ in /home/user/h/nixpkgs/pkgs/development/haskell-modules/hackage-packages.nix:12 is marked as broken, refusing to evaluate.

       a) To temporarily allow broken packages, you can use an environment variable
          for a single invocation of the nix tools.

            $ export NIXPKGS_ALLOW_BROKEN=1

        Note: For `nix shell`, `nix build`, `nix develop` or any other Nix 2.4+
        (Flake) command, `--impure` must be passed in order to read this
        environment variable.

       b) For `nixos-rebuild` you can set
         { nixpkgs.config.allowBroken = true; }
       in configuration.nix to override this.

       c) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
         { allowBroken = true; }
       to ~/.config/nixpkgs/config.nix.


```

I try to avoid `toPretty` on values of unknown shape.
