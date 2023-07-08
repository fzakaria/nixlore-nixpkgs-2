From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] Initial buildZigPackage
Date: Sat, 08 Jul 2023 11:55:44 +0000
Message-ID: <241741.rc1257245394@nixpkgs.nixlore.dev>
In-Reply-To: <241741.patch.c10ea61e0ead@nixpkgs.nixlore.dev>
References: <241741@nixpkgs.nixlore.dev> <241741.patch.c10ea61e0ead@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/241741#discussion_r1257245394
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/zig/build-zig-package/default.nix b/pkgs/build-support/zig/build-zig-package/default.nix
> @@ -0,0 +1,44 @@
> [...]
> +
> +let
> +  wrapDerivation = f:
> +    stdenv.mkDerivation (finalAttrs:
> +      f (lib.toFunction argsFun finalAttrs)
> +    );
> +in
> +wrapDerivation (

```suggestion
  changeDerivationArgs = f:
    stdenv.mkDerivation (finalAttrs:
      f (lib.toFunction argsFun finalAttrs)
    );
in
changeDerivationArgs (
```

The derivation itself isn't wrapped (which is good).
