From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] tmux: build with utempter
Date: Tue, 15 Nov 2022 09:45:25 +0000
Message-ID: <201183.rc1022565835@nixpkgs.nixlore.dev>
In-Reply-To: <201183.rc1022442352@nixpkgs.nixlore.dev>
References: <201183@nixpkgs.nixlore.dev> <201183.rc1022442352@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/201183#discussion_r1022565835
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libutempter/default.nix b/pkgs/development/libraries/libutempter/default.nix
> @@ -4,17 +4,19 @@ with lib;
> [...]
> -  version = "1.1.6";
> +  version = "1.2.1";
>  
>    src = fetchurl {
> -    url = "mirror://ubuntu/pool/main/libu/libutempter/libutempter_${version}.orig.tar.bz2";
> -    sha256 = "15y3xbgznjxnfmix4xg3bwmqdvghdw7slbhazb0ybmyf65gmd65q";
> +    url = "http://ftp.altlinux.org/pub/people/ldv/utempter/libutempter-${version}.tar.gz";
> +    sha256 = "sha256-ln/vNy85HeUBhDrYdXDGz12r2WUfAPF4MJD7wSsqNMs=";

when we decide to use hash instead of sha256 for all things we can just `sd 'sha256 = "sha256-' 'hash = "sha256-' $(fd --type f)`
