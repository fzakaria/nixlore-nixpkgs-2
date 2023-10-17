From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libunwind: 1.6.2 -> 1.7.2
Date: Tue, 17 Oct 2023 18:03:40 +0000
Message-ID: <253133.rc1362553876@nixpkgs.nixlore.dev>
In-Reply-To: <253133.patch.803ba5276526@nixpkgs.nixlore.dev>
References: <253133@nixpkgs.nixlore.dev> <253133.patch.803ba5276526@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/253133#discussion_r1362553876
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libunwind/default.nix b/pkgs/development/libraries/libunwind/default.nix
> @@ -2,21 +2,13 @@
> [...]
>    pname = "libunwind";
> -  version = "1.6.2";
> +  version = "1.7.2";
>  
>    src = fetchurl {
> -    url = "mirror://savannah/libunwind/${pname}-${version}.tar.gz";
> -    sha256 = "sha256-SmrsZmmR+0XQiJxErt6K1usQgHHDVU/N/2cfnJR5SXY=";
> +    url = "https://github.com/libunwind/libunwind/releases/download/v${version}/libunwind-${version}.tar.gz";

Should we use their provided tarballs, or should we rather use `fetchFromGitHub`? I can't seem to find any CI job creating those tarballs.
