From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] youtube-music: Respect NIXOS_OZONE_WL
Date: Sun, 27 Aug 2023 17:40:45 +0000
Message-ID: <250182.rc1306699281@nixpkgs.nixlore.dev>
In-Reply-To: <250182.rc1301697998@nixpkgs.nixlore.dev>
References: <250182@nixpkgs.nixlore.dev> <250182.rc1301697998@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/250182#discussion_r1306699281
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/youtube-music/default.nix b/pkgs/applications/audio/youtube-music/default.nix
> @@ -36,4 +39,6 @@ appimageTools.wrapType2 rec {
>      maintainers = [ maintainers.aacebedo ];
>      mainProgram = "youtube-music";
>    };
> -}
> +}).overrideAttrs ({ nativeBuildInputs ? [ ], ... }: {

A nicer way would be to change wrapType2 to support this
