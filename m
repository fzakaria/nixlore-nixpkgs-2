From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [staging-next] swift: bootstrap using system stdlib
Date: Sun, 22 Jan 2023 02:58:11 +0000
Message-ID: <211908.rc1083382999@nixpkgs.nixlore.dev>
In-Reply-To: <211908.patch.7220d26ed5d2@nixpkgs.nixlore.dev>
References: <211908@nixpkgs.nixlore.dev> <211908.patch.7220d26ed5d2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/211908#discussion_r1083382999
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/swift/compiler/default.nix b/pkgs/development/compilers/swift/compiler/default.nix
> @@ -418,6 +447,12 @@ in stdenv.mkDerivation {
> [...]
>      buildProject swift
>  
> +    ${lib.optionalString stdenv.isDarwin ''
> +    # Restore search paths to remove appleSwiftCore.
> +    export NIX_SWIFTFLAGS_COMPILE="$OLD_NIX_SWIFTFLAGS_COMPILE"
> +    export NIX_LDFLAGS="$OLD_NIX_LDFLAGS"
> +    ''}
> +

```suggestion
  '' + lib.optionalString stdenv.isDarwin ''
    # Restore search paths to remove appleSwiftCore.
    export NIX_SWIFTFLAGS_COMPILE="$OLD_NIX_SWIFTFLAGS_COMPILE"
    export NIX_LDFLAGS="$OLD_NIX_LDFLAGS"
  '' + ''
```
