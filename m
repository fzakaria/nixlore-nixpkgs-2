From: "berbiche" <berbiche@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] john: add gcc11 patch
Date: Mon, 25 Apr 2022 23:53:34 +0000
Message-ID: <170013.rc858109908@nixpkgs.nixlore.dev>
In-Reply-To: <170013.patch.733730eff86f@nixpkgs.nixlore.dev>
References: <170013@nixpkgs.nixlore.dev> <170013.patch.733730eff86f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/170013#discussion_r858109908
X-GitHub-Login: berbiche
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

Should we rename the version string above?
The tag on GitHub is different from the release on the archive.
