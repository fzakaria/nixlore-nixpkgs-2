From: "applePrincess" <applePrincess@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] john: add gcc11 patch
Date: Tue, 26 Apr 2022 06:28:31 +0000
Message-ID: <170013.rc858325065@nixpkgs.nixlore.dev>
In-Reply-To: <170013.rc858109908@nixpkgs.nixlore.dev>
References: <170013@nixpkgs.nixlore.dev> <170013.rc858109908@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/170013#discussion_r858325065
X-GitHub-Login: applePrincess
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/john/default.nix b/pkgs/tools/security/john/default.nix
> @@ -8,11 +8,21 @@ stdenv.mkDerivation rec {
> [...]
>  
> -  src = fetchurl {
> -    url = "http://www.openwall.com/john/k/${pname}-${version}.tar.xz";
> -    sha256 = "0fvz3v41hnaiv1ggpxanfykyfjq79cwp9qcqqn63vic357w27lgm";
> +  src = fetchFromGitHub {
> +    owner = "openwall";
> +    repo = pname;
> +    rev = "1.9.0-Jumbo-1";

*vernum-jumbo-n* means that this version is community enhanced (e.g. more ciphers can be used) version forked from *vernum* and the current development phase is *n*
