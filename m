From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] BeatSaberModManager: wrap with xdg-utils
Date: Mon, 29 May 2023 08:11:28 +0000
Message-ID: <234637.rc1209044691@nixpkgs.nixlore.dev>
In-Reply-To: <234637.rc1209040549@nixpkgs.nixlore.dev>
References: <234637@nixpkgs.nixlore.dev> <234637.rc1209040549@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/234637#discussion_r1209044691
X-GitHub-Login: Atemu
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

Well, it's too late now, I merged one minute before you commented D:

I don't think overriding the environment's xdg-utils is too bad since it's a very narrow scope. Also, we can't know whether the environment's xdg-utils works or not while we can be pretty sure ours does.
