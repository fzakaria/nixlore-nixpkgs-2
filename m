From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixStatic: Fix darwin.
Date: Mon, 05 Jun 2023 07:27:31 +0000
Message-ID: <235990.rc1217641909@nixpkgs.nixlore.dev>
In-Reply-To: <235990.patch.fd8e2ca0df35@nixpkgs.nixlore.dev>
References: <235990@nixpkgs.nixlore.dev> <235990.patch.fd8e2ca0df35@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/235990#discussion_r1217641909
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/stdenv/adapters.nix b/pkgs/stdenv/adapters.nix
> @@ -95,18 +95,20 @@ rec {
>    makeStaticDarwin = stdenv: stdenv.override (old: {
>      # extraBuildInputs are dropped in cross.nix, but darwin still needs them
>      extraBuildInputs = [ pkgs.buildPackages.darwin.CF ];
> -    mkDerivationFromStdenv = extendMkDerivationArgs old (args: {
> -      NIX_CFLAGS_LINK = toString (args.NIX_CFLAGS_LINK or "")
> +    mkDerivationFromStdenv = withOldMkDerivation old (stdenv: mkDerivationSuper: args:
> +    (mkDerivationSuper args).overrideAttrs(finalAttrs: {

```suggestion
    (mkDerivationSuper args).overrideAttrs (finalAttrs: {
```
