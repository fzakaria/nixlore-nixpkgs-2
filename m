From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] apacheHttpdPackages.mod_python: fix darwin build
Date: Tue, 11 May 2021 16:15:27 +0000
Message-ID: <122572.rc630330148@nixpkgs.nixlore.dev>
In-Reply-To: <122572.rc630281897@nixpkgs.nixlore.dev>
References: <122572@nixpkgs.nixlore.dev> <122572.rc630281897@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122572#discussion_r630330148
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/http/apache-modules/mod_python/default.nix b/pkgs/servers/http/apache-modules/mod_python/default.nix
> @@ -24,7 +24,7 @@ stdenv.mkDerivation rec {
>  
>    passthru = { inherit apacheHttpd; };
>  
> -  buildInputs = [ apacheHttpd python2 ];
> +  buildInputs = [ apacheHttpd python2 libintl ];

it's a common pattern to expose os-specific dependencies as null on the unsupported patterns.

mkDerivation filters out null values.
