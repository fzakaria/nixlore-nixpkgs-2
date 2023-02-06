From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] treewide: don't set phases
Date: Mon, 06 Feb 2023 14:45:21 +0000
Message-ID: <186899.rc1097475669@nixpkgs.nixlore.dev>
In-Reply-To: <186899.patch.0f337f82a97d@nixpkgs.nixlore.dev>
References: <186899@nixpkgs.nixlore.dev> <186899.patch.0f337f82a97d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/186899#discussion_r1097475669
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/maintainers/scripts/nix-generate-from-cpan.nix b/maintainers/scripts/nix-generate-from-cpan.nix
> @@ -7,9 +7,7 @@ stdenv.mkDerivation {
>      makeWrapper perl GetoptLongDescriptive CPANPLUS Readonly LogLog4perl
>    ];
>  
> -  phases = [ "installPhase" ];
> -
> -  installPhase =
> +  buildCommand =

buildCommand should be discouraged too.
