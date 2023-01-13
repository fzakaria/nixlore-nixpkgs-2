From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libtool: drop unused auto* dependencies
Date: Fri, 13 Jan 2023 21:55:23 +0000
Message-ID: <210118.rc1070103083@nixpkgs.nixlore.dev>
In-Reply-To: <210118.patch.6becbd39707f@nixpkgs.nixlore.dev>
References: <210118@nixpkgs.nixlore.dev> <210118.patch.6becbd39707f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/210118#discussion_r1070103083
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/misc/libtool/libtool2.nix b/pkgs/development/tools/misc/libtool/libtool2.nix
> @@ -23,28 +23,22 @@ stdenv.mkDerivation rec {
> [...]
> +    # avoid help2man run after 'libtoolize.in' update
> +    touch doc/libtoolize.1
>    '';
>  
>    strictDeps = true;
> -  nativeBuildInputs = [ autoconf automake help2man m4 perl ];
> +  # As libtool is an early bootstrap dependency try hard not to
> +  # add autoconf and automake dependencies here. That way we can

```suggestion
  # add autoconf and automake or help2man dependencies here. That way we can
```
