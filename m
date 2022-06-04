From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] buildRubyGem: fix bundix cross
Date: Sat, 04 Jun 2022 22:19:12 +0000
Message-ID: <175871.rc889621331@nixpkgs.nixlore.dev>
In-Reply-To: <175871@nixpkgs.nixlore.dev>
References: <175871@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/175871#discussion_r889621331
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/version-management/git-lfs/default.nix b/pkgs/applications/version-management/git-lfs/default.nix
> @@ -19,17 +19,18 @@ buildGoPackage rec {
>  
>    subPackages = [ "." ];
>  
> -  preBuild = ''
> +  # fork/exec /build/go-build2056524003/b001/exe/mangen: exec format error

This means we need to build the mangen command for the current platform. I am not sure we have support for that in goPackages.
