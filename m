From: "winterqt" <winterqt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] samtools: Fix cross-compilation
Date: Sun, 24 Jul 2022 18:06:02 +0000
Message-ID: <182705.rc928293553@nixpkgs.nixlore.dev>
In-Reply-To: <182705.rc928293162@nixpkgs.nixlore.dev>
References: <182705@nixpkgs.nixlore.dev> <182705.rc928293162@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/182705#discussion_r928293553
X-GitHub-Login: winterqt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/biology/samtools/default.nix b/pkgs/applications/science/biology/samtools/default.nix
> @@ -38,7 +38,8 @@ stdenv.mkDerivation rec {
>  
>    enableParallelBuilding = true;
>  
> -  doCheck = true;
> +  # tests require `bgzip` from the htslib package

I was going to suggest that as well but it seems like `htslib` is needed both for that binary and as an actual library. If it was added to both, would things still function as expected?
