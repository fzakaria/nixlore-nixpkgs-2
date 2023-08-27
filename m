From: "hacker1024" <hacker1024@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] youtube-music: Respect NIXOS_OZONE_WL
Date: Sun, 27 Aug 2023 23:34:41 +0000
Message-ID: <250182.rc1306746985@nixpkgs.nixlore.dev>
In-Reply-To: <250182.rc1306699183@nixpkgs.nixlore.dev>
References: <250182@nixpkgs.nixlore.dev> <250182.rc1306699183@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/250182#discussion_r1306746985
X-GitHub-Login: hacker1024
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/youtube-music/default.nix b/pkgs/applications/audio/youtube-music/default.nix
> @@ -11,13 +11,16 @@ let
> [...]
> +(appimageTools.wrapType2 rec {
>    inherit pname version src;
>    extraPkgs = pkgs: (appimageTools.defaultFhsEnvArgs.multiPkgs pkgs)
>      ++ [ pkgs.libappindicator ];
>  
>    extraInstallCommands = ''
>      mv $out/bin/{${pname}-${version},${pname}}
> +    wrapProgram "$out/bin/${pname}" \

The `mv` command in the line above uses `pname`. Why the inconsistency?
