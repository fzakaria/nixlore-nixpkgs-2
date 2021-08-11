From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] [WIP] fragments: init at 2.0-unstable
Date: Wed, 11 Aug 2021 10:01:54 +0000
Message-ID: <132819.rc686684619@nixpkgs.nixlore.dev>
In-Reply-To: <132819.patch.d8ad340b532b@nixpkgs.nixlore.dev>
References: <132819@nixpkgs.nixlore.dev> <132819.patch.d8ad340b532b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/132819#discussion_r686684619
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/p2p/fragments/default.nix b/pkgs/applications/networking/p2p/fragments/default.nix
> @@ -89,7 +94,12 @@ rustPlatform.buildRustPackage rec {
> [...]
>  
> -  #patches = [ ./find_library.patch ];
> +  # Don't use buildRustPackage phases, only use it for rust deps setup
> +  configurePhase = null;
> +  buildPhase = null;
> +  doCheck = true;
> +  checkPhase = null;
> +  installPhase = null;

Please use the don't variants instead.
