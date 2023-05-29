From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] BeatSaberModManager: wrap with xdg-utils
Date: Mon, 29 May 2023 08:06:16 +0000
Message-ID: <234637.rc1209040549@nixpkgs.nixlore.dev>
In-Reply-To: <234637.patch.bcbb670c152c@nixpkgs.nixlore.dev>
References: <234637@nixpkgs.nixlore.dev> <234637.patch.bcbb670c152c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/234637#discussion_r1209040549
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/BeatSaberModManager/default.nix b/pkgs/games/BeatSaberModManager/default.nix
> @@ -47,6 +49,11 @@ buildDotnetModule rec {
>      fontconfig
>    ];
>  
> +  # Required for OneClick
> +  makeWrapperArgs = [
> +    ''--prefix PATH : "${lib.makeBinPath [ xdg-utils ]}"''

Please make this a `--suffix` because we want `xdg-open` to be available somehow but we don't want to override what is already in the environment.
