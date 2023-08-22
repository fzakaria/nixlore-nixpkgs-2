From: "aacebedo" <aacebedo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] youtube-music: Respect NIXOS_OZONE_WL
Date: Tue, 22 Aug 2023 14:00:53 +0000
Message-ID: <250182.rc1301697998@nixpkgs.nixlore.dev>
In-Reply-To: <250182.patch.509b5ad9dbae@nixpkgs.nixlore.dev>
References: <250182@nixpkgs.nixlore.dev> <250182.patch.509b5ad9dbae@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/250182#discussion_r1301697998
X-GitHub-Login: aacebedo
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

Can you put the nativeBuildInputs inside the derivation instead as an override?
