From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [staging-next] libtiff: fix build on darwin
Date: Mon, 25 Jan 2021 11:49:58 +0000
Message-ID: <110729.rc563664289@nixpkgs.nixlore.dev>
In-Reply-To: <110729.rc563410807@nixpkgs.nixlore.dev>
References: <110729@nixpkgs.nixlore.dev> <110729.rc563410807@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/110729#discussion_r563664289
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libtiff/default.nix b/pkgs/development/libraries/libtiff/default.nix
> @@ -18,6 +18,10 @@ stdenv.mkDerivation rec {
>      sha256 = "0d46bdvxdiv59lxnb0xz9ywm8arsr6xsapi5s6y6vnys2wjz6aax";
>    };
>  
> +  cmakeFlags = if stdenv.isDarwin then [
> +    "-DCMAKE_SKIP_BUILD_RPATH=OFF"
> +  ] else null;

I am personally not a big fan of such tricks but if it takes to long to rebuild on staging-next then I guess it it is fine.
