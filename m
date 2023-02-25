From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gmic-qt: fix build with 3.2.1
Date: Sat, 25 Feb 2023 00:28:17 +0000
Message-ID: <218074.rc1117826466@nixpkgs.nixlore.dev>
In-Reply-To: <218074.patch.fd3e2b49f4a3@nixpkgs.nixlore.dev>
References: <218074@nixpkgs.nixlore.dev> <218074.patch.fd3e2b49f4a3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/218074#discussion_r1117826466
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/graphics/gmic-qt/default.nix b/pkgs/tools/graphics/gmic-qt/default.nix
> @@ -54,13 +54,21 @@ mkDerivation rec {
> [...]
>  
> -  src = fetchFromGitHub {
> -    owner = "c-koi";
> -    repo = "gmic-qt";
> -    rev = "v.${version}";
> -    sha256 = "sha256-z+GtYLBcHVufXwdeSd8WKmPmU1+/EKMv26kNaEgyt5w=";
> +  src = fetchzip {
> +    url = "https://gmic.eu/files/source/gmic_${version}.tar.gz";

IIRC, I switched to git because the tarball was missing some CMake files for `gmic` and I wanted to ensure that system GMic and CImg is actually used. Though that could be also achieved by removing the appropriate directories in `postPatch`.
