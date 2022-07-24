From: "vs49688" <vs49688@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] navidrome: fix darwin build, version numbering, and tests
Date: Sun, 24 Jul 2022 07:52:40 +0000
Message-ID: <182647.rc928214639@nixpkgs.nixlore.dev>
In-Reply-To: <182647.rc928208496@nixpkgs.nixlore.dev>
References: <182647@nixpkgs.nixlore.dev> <182647.rc928208496@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/182647#discussion_r928214639
X-GitHub-Login: vs49688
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

A smaller binary is a better binary? I'll just remove them.
