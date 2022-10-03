From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] treewide: *Flags convert to list from str
Date: Mon, 03 Oct 2022 18:05:35 +0000
Message-ID: <194256.rc986080798@nixpkgs.nixlore.dev>
In-Reply-To: <194256.patch.7e4947131637@nixpkgs.nixlore.dev>
References: <194256@nixpkgs.nixlore.dev> <194256.patch.7e4947131637@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/194256#discussion_r986080798
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/biology/megahit/default.nix b/pkgs/applications/science/biology/megahit/default.nix
> @@ -14,7 +14,7 @@ stdenv.mkDerivation rec {
>    nativeBuildInputs = [ cmake ];
>    buildInputs = [ zlib ];
>  
> -  cmakeFlags = lib.optional stdenv.hostPlatform.isStatic [
> +  cmakeFlags = lib.optionals stdenv.hostPlatform.isStatic [

on the other hand this was wrong before and should definitely be changed.
