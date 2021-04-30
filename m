From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] ffmpeg_3 -> ffmpeg patches
Date: Fri, 30 Apr 2021 01:56:00 +0000
Message-ID: <120802.rc623533919@nixpkgs.nixlore.dev>
In-Reply-To: <120802.rc621071352@nixpkgs.nixlore.dev>
References: <120802@nixpkgs.nixlore.dev> <120802.rc621071352@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120802#discussion_r623533919
X-GitHub-Login: SuperSandro2000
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

just make sure to remove it when it is no longer used.
