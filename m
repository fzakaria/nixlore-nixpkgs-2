From: "stephank" <stephank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] apacheHttpdPackages.mod_python: fix darwin build
Date: Tue, 11 May 2021 15:32:17 +0000
Message-ID: <122572.rc630288839@nixpkgs.nixlore.dev>
In-Reply-To: <122572.rc630281897@nixpkgs.nixlore.dev>
References: <122572@nixpkgs.nixlore.dev> <122572.rc630281897@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122572#discussion_r630288839
X-GitHub-Login: stephank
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

libintl is defined as null for glibc platforms: https://github.com/NixOS/nixpkgs/blob/b1eb90c00fedd4f6b15763e1ea6fafaa4338543a/pkgs/top-level/all-packages.nix#L16051-L16052
