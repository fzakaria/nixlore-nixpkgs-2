From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] ffmpeg_3 -> ffmpeg patches
Date: Thu, 29 Apr 2021 01:09:22 +0000
Message-ID: <120802.rc622669483@nixpkgs.nixlore.dev>
In-Reply-To: <120802.rc621071352@nixpkgs.nixlore.dev>
References: <120802@nixpkgs.nixlore.dev> <120802.rc621071352@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120802#discussion_r622669483
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/video/aegisub/default.nix b/pkgs/applications/video/aegisub/default.nix
> @@ -46,71 +46,76 @@ assert alsaSupport -> (alsaLib != null);
> [...]
>  assert portaudioSupport -> (portaudio != null);
>  
> -with lib;
> -stdenv.mkDerivation
> - rec {
> +let
> +  inherit (lib) optional;
> +in

It is used four times in a row. It is clearer to use it this way instead of throwing all lib in the scope.
