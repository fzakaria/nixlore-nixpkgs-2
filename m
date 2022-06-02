From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] buildRubyGem: fix bundix cross
Date: Thu, 02 Jun 2022 12:25:05 +0000
Message-ID: <175871.rc887892024@nixpkgs.nixlore.dev>
In-Reply-To: <175871.rc887789721@nixpkgs.nixlore.dev>
References: <175871@nixpkgs.nixlore.dev> <175871.rc887789721@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/175871#discussion_r887892024
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/version-management/git-lfs/default.nix b/pkgs/applications/version-management/git-lfs/default.nix
> @@ -19,7 +19,8 @@ buildGoPackage rec {
>  
>    subPackages = [ "." ];
>  
> -  preBuild = ''
> +  # fork/exec /build/go-build2056524003/b001/exe/mangen: exec format error
> +  preBuild = lib.optionalString (stdenv.hostPlatform == stdenv.buildPlatform)''

made postBuild and postInstall conditional
