From: "Mindavi" <Mindavi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libxklavier: support cross-compilation
Date: Thu, 25 Nov 2021 21:04:20 +0000
Message-ID: <146884.rc757125938@nixpkgs.nixlore.dev>
In-Reply-To: <146884.rc753853983@nixpkgs.nixlore.dev>
References: <146884@nixpkgs.nixlore.dev> <146884.rc753853983@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/146884#discussion_r757125938
X-GitHub-Login: Mindavi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libxklavier/default.nix b/pkgs/development/libraries/libxklavier/default.nix
> @@ -13,14 +13,12 @@ stdenv.mkDerivation rec {
>  
>    patches = [ ./honor-XKB_CONFIG_ROOT.patch ];
>  
> -  outputs = [ "out" "dev" "devdoc" ];
> +  outputs = [ "out" "dev" ] ++ lib.optionals (stdenv.buildPlatform == stdenv.hostPlatform) [ "devdoc" ];

Done. Thanks for the suggestion!
