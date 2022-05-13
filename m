From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lua: fix on darwin by using makeBinaryWrapper
Date: Fri, 13 May 2022 14:35:09 +0000
Message-ID: <172749.rc872469903@nixpkgs.nixlore.dev>
In-Reply-To: <172749.patch.b26024ba991c@nixpkgs.nixlore.dev>
References: <172749@nixpkgs.nixlore.dev> <172749.patch.b26024ba991c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/172749#discussion_r872469903
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/typesetting/sile/default.nix b/pkgs/tools/typesetting/sile/default.nix
> @@ -82,7 +82,16 @@ stdenv.mkDerivation rec {
> [...]
> +    pushd libtexpdf
> +    libpath=$(realpath $(pwd)/../..)/lib
> +    mkdir -p $libpath
> +    ./libtool --mode=install install -c libtexpdf.la  $libpath
> +    popd
> +  '';
> +
> +  #doCheck = true;

```suggestion
```
