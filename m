From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] arrow-cpp: pin jemalloc tarball
Date: Thu, 09 Jun 2022 20:13:44 +0000
Message-ID: <177037.rc893915135@nixpkgs.nixlore.dev>
In-Reply-To: <177037.patch.9c0e8711f22a@nixpkgs.nixlore.dev>
References: <177037@nixpkgs.nixlore.dev> <177037.patch.9c0e8711f22a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/177037#discussion_r893915135
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/arrow-cpp/default.nix b/pkgs/development/libraries/arrow-cpp/default.nix
> @@ -78,11 +78,15 @@ stdenv.mkDerivation rec {
> [...]
> -  ${if enableJemalloc then "ARROW_JEMALLOC_URL" else null} = jemalloc.src;
> -
>    # versions are all taken from
>    # https://github.com/apache/arrow/blob/apache-arrow-8.0.0/cpp/thirdparty/versions.txt
>  
> +  ${if enableJemalloc then "ARROW_JEMALLOC_URL" else null} = fetchurl {
> +    url =
> +      "https://github.com/jemalloc/jemalloc/releases/download/5.2.1/jemalloc-5.2.1.tar.bz2";

```suggestion
    url = "https://github.com/jemalloc/jemalloc/releases/download/5.2.1/jemalloc-5.2.1.tar.bz2";
```
