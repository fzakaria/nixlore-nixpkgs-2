From: "vs49688" <vs49688@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] navidrome: fix darwin build, version numbering, and tests
Date: Sun, 24 Jul 2022 06:22:19 +0000
Message-ID: <182647.rc928202769@nixpkgs.nixlore.dev>
In-Reply-To: <182647.rc928199698@nixpkgs.nixlore.dev>
References: <182647@nixpkgs.nixlore.dev> <182647.rc928199698@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/182647#discussion_r928202769
X-GitHub-Login: vs49688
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

When using `-trimpath`, the unit tests can't find any of their needed files, so they fail. Removing it fixes them.

I've hit this same test issue when packaging other Go projects, so perhaps there's something wider that can be done.
