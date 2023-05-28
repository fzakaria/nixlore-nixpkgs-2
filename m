From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] BeatSaberModManager: wrap with xdg-utils
Date: Sun, 28 May 2023 16:39:17 +0000
Message-ID: <234637.rc1208598615@nixpkgs.nixlore.dev>
In-Reply-To: <234637.rc1208596650@nixpkgs.nixlore.dev>
References: <234637@nixpkgs.nixlore.dev> <234637.rc1208596650@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/234637#discussion_r1208598615
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/BeatSaberModManager/default.nix b/pkgs/games/BeatSaberModManager/default.nix
> @@ -47,6 +49,12 @@ buildDotnetModule rec {
>      fontconfig
>    ];
>  
> +  # Required for OneClick
> +  postFixup = ''

This produces a much larger wrapper which also injects the dotnet runtime and runtimeDeps. That doesn't sound bad but I'm not 100% sure I'd want that.
