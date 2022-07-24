From: "squalus" <squalus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] navidrome: fix darwin build, version numbering, and tests
Date: Sun, 24 Jul 2022 07:11:42 +0000
Message-ID: <182647.rc928208496@nixpkgs.nixlore.dev>
In-Reply-To: <182647.patch.0889899f0476@nixpkgs.nixlore.dev>
References: <182647@nixpkgs.nixlore.dev> <182647.patch.0889899f0476@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/182647#discussion_r928208496
X-GitHub-Login: squalus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/misc/navidrome/default.nix b/pkgs/servers/misc/navidrome/default.nix
> @@ -41,7 +41,13 @@ buildGoModule {
>  
>    buildInputs = [ taglib zlib ];
>  
> -  CGO_CFLAGS = [ "-Wno-return-local-addr" ];
> +  ldflags = [
> +    "-s" "-w"

Why is `-s -w` desired here? My understanding is that this strips some stuff out of the binary. It looks like some things do this in nixpkgs, but most go builds do not.
