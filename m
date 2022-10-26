From: "lovesegfault" <lovesegfault@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] opencpn: add darwin support
Date: Wed, 26 Oct 2022 10:43:00 +0000
Message-ID: <197759.rc1005518860@nixpkgs.nixlore.dev>
In-Reply-To: <197759.patch.260c760ca4ed@nixpkgs.nixlore.dev>
References: <197759@nixpkgs.nixlore.dev> <197759.patch.260c760ca4ed@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/197759#discussion_r1005518860
X-GitHub-Login: lovesegfault
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/opencpn/default.nix b/pkgs/applications/misc/opencpn/default.nix
> @@ -48,9 +51,32 @@ stdenv.mkDerivation rec {
>      hash = "sha256-sNZYf/2gtjRrrGPuazVnKTgcuIQpKPazhexqlK21T4g=";
>    };
>  
> -  nativeBuildInputs = [ cmake lsb-release pkg-config ];
> +  patches = [
> +    (fetchpatch {
> +      url = "https://patch-diff.githubusercontent.com/raw/OpenCPN/OpenCPN/pull/2473.patch";

Since the PR was merged, please use the URL from the commit to master:

https://github.com/OpenCPN/OpenCPN/commit/30fa16850ba97d3df0622273947e3e3975b8e6c0.patch
