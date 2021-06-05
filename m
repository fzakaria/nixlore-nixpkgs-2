From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vscode: fix linking errors
Date: Sat, 05 Jun 2021 23:04:16 +0000
Message-ID: <124850.rc646046276@nixpkgs.nixlore.dev>
In-Reply-To: <124850.rc642907369@nixpkgs.nixlore.dev>
References: <124850@nixpkgs.nixlore.dev> <124850.rc642907369@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/124850#discussion_r646046276
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/vscode/generic.nix b/pkgs/applications/editors/vscode/generic.nix
> @@ -14,7 +15,7 @@
>  
>  let
>    inherit (stdenv.hostPlatform) system;
> -  unwrapped = stdenv.mkDerivation {
> +  unwrapped = stdenv.mkDerivation rec {

Using it libs and pure functions can lead to confusion but in mkDerivation it is totally normal to use and encouraged.
