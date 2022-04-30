From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] coccinelle: 1.1.0 -> 1.1.1
Date: Sat, 30 Apr 2022 13:40:34 +0000
Message-ID: <171019.rc862356981@nixpkgs.nixlore.dev>
In-Reply-To: <171019.patch.d3515dd4a78f@nixpkgs.nixlore.dev>
References: <171019@nixpkgs.nixlore.dev> <171019.patch.d3515dd4a78f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/171019#discussion_r862356981
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/misc/coccinelle/default.nix b/pkgs/development/tools/misc/coccinelle/default.nix
> @@ -1,21 +1,36 @@
> [...]
>    pname = "coccinelle";
> -  version = "1.1.0";
> +  version = "1.1.1";
>  
> -  src = fetchurl {
> -    url = "https://coccinelle.gitlabpages.inria.fr/website/distrib/${pname}-${version}.tar.gz";
> -    sha256 = "0k0x4qnxzj8fymkp6y9irggcah070hj7hxq8l6ddj8ccpmjbhnsb";
> +  src = fetchFromGitHub {

Why are you switching to GitHub? If there are official release tarballs, they should be used instead, as they are specifically intended for packaging purpose (whereas GitHub repos are primarily development-oriented).

The release tarballs also have the configure scripts already generated, so you no longer need `automake`, `autoconf` etc.
