From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] spice: 0.15.0 -> 0.15.1
Date: Sat, 04 Feb 2023 22:46:23 +0000
Message-ID: <214385.rc1096595504@nixpkgs.nixlore.dev>
In-Reply-To: <214385.patch.a1aee2918e22@nixpkgs.nixlore.dev>
References: <214385@nixpkgs.nixlore.dev> <214385.patch.a1aee2918e22@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/214385#discussion_r1096595504
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/spice/default.nix b/pkgs/development/libraries/spice/default.nix
> @@ -37,11 +39,11 @@ in
>  
>  stdenv.mkDerivation rec {
>    pname = "spice";
> -  version = "0.15.0";
> +  version = "0.15.1";
>  
> -  src = fetchurl {
> +  src = fetchzip {

Why use `fetchzip`? That will unnecessarily create extra store entry for the unpacked source.
