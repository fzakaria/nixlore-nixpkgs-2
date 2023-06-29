From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zcash: 5.4.2 -> 5.7.0
Date: Thu, 29 Jun 2023 14:05:35 +0000
Message-ID: <229810.rc1246671584@nixpkgs.nixlore.dev>
In-Reply-To: <229810.patch.f0a54a1cf790@nixpkgs.nixlore.dev>
References: <229810@nixpkgs.nixlore.dev> <229810.patch.f0a54a1cf790@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/229810#discussion_r1246671584
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/blockchains/zcash/default.nix b/pkgs/applications/blockchains/zcash/default.nix
> @@ -49,15 +113,19 @@ rustPlatform.buildRustPackage.override { inherit stdenv; } rec {
> [...]
>  
> -  CXXFLAGS = [
> -    "-I${lib.getDev utf8cpp}/include/utf8cpp"
> -    "-I${lib.getDev cxx-rs}/include"
> -  ];
> +  preConfigure = ''
> +    export CFLAGS="-pipe -O3 -Wno-unknown-warning-option"
> +    export CXXFLAGS="-pipe -O3 -Wno-unknown-warning-option -I${lib.getDev utf8cpp}/include/utf8cpp -I${lib.getDev cxx-rs}/include"

Shouldn't this come out of the configure scripts?
