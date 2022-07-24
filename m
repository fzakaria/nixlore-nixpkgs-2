From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] navidrome: fix darwin build, version numbering, and tests
Date: Sun, 24 Jul 2022 06:41:07 +0000
Message-ID: <182647.rc928204886@nixpkgs.nixlore.dev>
In-Reply-To: <182647.rc928199698@nixpkgs.nixlore.dev>
References: <182647@nixpkgs.nixlore.dev> <182647.rc928199698@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/182647#discussion_r928204886
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/misc/navidrome/default.nix b/pkgs/servers/misc/navidrome/default.nix
> @@ -52,7 +58,9 @@ buildGoModule {
>        --prefix PATH : ${lib.makeBinPath [ ffmpeg ]}
>    '';
>  
> -  doCheck = false;
> +  preCheck = ''
> +    export GOFLAGS=''${GOFLAGS//-trimpath/}

We use trimpath to remove references to the go compiler in the resulting build: 

https://github.com/NixOS/nixpkgs/blob/2f0c3be57c348f4cfd8820f2d189e29a685d9c41/pkgs/development/go-modules/generic/default.nix#L145
