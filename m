From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pkgsCross.ppc64.libffi: pull patch to support gcc-12
Date: Thu, 02 Jun 2022 21:17:40 +0000
Message-ID: <175914.rc888421485@nixpkgs.nixlore.dev>
In-Reply-To: <175914.rc888374042@nixpkgs.nixlore.dev>
References: <175914@nixpkgs.nixlore.dev> <175914.rc888374042@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/175914#discussion_r888421485
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libffi/default.nix b/pkgs/development/libraries/libffi/default.nix
> @@ -21,7 +21,19 @@ stdenv.mkDerivation rec {
>      sha256 = "081nx7wpzds168jbr59m34n6s3lyiq6r8zggvqxvlslsc4hvf3sl";
>    };
>  
> -  patches = [];
> +  patches = []
> +    ++ lib.optional stdenv.hostPlatform.isPower [

Causes circular dependency:

```
$ nix build -f. libffi
error: anonymous function at /home/slyfox/dev/git/nixpkgs-master/pkgs/build-support/fetchurl/boot.nix:5:1 called with unexpected argument 'postFetch'

       at /home/slyfox/dev/git/nixpkgs-master/pkgs/build-support/fetchpatch/default.nix:31:1:

           30| in
           31| lib.throwIfNot (excludes == [] || includes == [])
             | ^
           32|   "fetchpatch: cannot use excludes and includes simultaneously"
```

I'll inline the patch.
