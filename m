From: "Mindavi" <Mindavi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] john: add gcc11 patch
Date: Tue, 26 Apr 2022 05:42:18 +0000
Message-ID: <170013.rc858292156@nixpkgs.nixlore.dev>
In-Reply-To: <170013.rc858109908@nixpkgs.nixlore.dev>
References: <170013@nixpkgs.nixlore.dev> <170013.rc858109908@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/170013#discussion_r858292156
X-GitHub-Login: Mindavi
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

Either way is fine, I think. What does the Jumbo-1 even mean anyway?
