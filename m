From: "Izorkin" <Izorkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] quictls: 3.0.3+quick_unstable-2022-05.04 -> 3.0.5+quick_unstable-2022-07.05
Date: Wed, 13 Jul 2022 13:30:53 +0000
Message-ID: <179751.rc920081587@nixpkgs.nixlore.dev>
In-Reply-To: <179751.rc920022834@nixpkgs.nixlore.dev>
References: <179751@nixpkgs.nixlore.dev> <179751.rc920022834@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/179751#discussion_r920081587
X-GitHub-Login: Izorkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/quictls/default.nix b/pkgs/development/libraries/quictls/default.nix
> @@ -118,13 +129,16 @@ stdenv.mkDerivation rec {
>  
>    enableParallelBuilding = true;
>  
> -  postInstall = lib.optionalString (!static) ''
> +  postInstall = (if static then ''
> +    # OPENSSLDIR has a reference to self
> +    ${removeReferencesTo}/bin/remove-references-to -t $out $out/lib/*.a

Thanks, fixed.
