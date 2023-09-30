From: "stelcodes" <stelcodes@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] davinci-resolve: 18.5.1 -> 18.6.2; add studio variant; various improvements
Date: Sat, 30 Sep 2023 18:45:24 +0000
Message-ID: <255577.rc1341997137@nixpkgs.nixlore.dev>
In-Reply-To: <255577.patch.f1361c508956@nixpkgs.nixlore.dev>
References: <255577@nixpkgs.nixlore.dev> <255577.patch.f1361c508956@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/255577#discussion_r1341997137
X-GitHub-Login: stelcodes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/video/davinci-resolve/default.nix b/pkgs/applications/video/davinci-resolve/default.nix
> @@ -22,13 +22,16 @@
> [...]
>  }:
>  
>  let
>    davinci = (
>      stdenv.mkDerivation rec {
> -      pname = "davinci-resolve";
> -      version = "18.5.1";
> +      pname = "davinci-resolve${if studioVariant then "-studio" else ""}";

Better to use `lib.optionalString` here
