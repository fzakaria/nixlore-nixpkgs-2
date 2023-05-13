From: "devusb" <devusb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] plex-mpv-shim: add shader packs
Date: Sat, 13 May 2023 02:50:07 +0000
Message-ID: <231563.rc1192905063@nixpkgs.nixlore.dev>
In-Reply-To: <231563.rc1192902144@nixpkgs.nixlore.dev>
References: <231563@nixpkgs.nixlore.dev> <231563.rc1192902144@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/231563#discussion_r1192905063
X-GitHub-Login: devusb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/video/plex-mpv-shim/default.nix b/pkgs/applications/video/plex-mpv-shim/default.nix
> @@ -1,15 +1,13 @@
> [...]
>    version = "1.11.0";
>  
> -  src = fetchFromGitHub {
> -    owner = "iwalton3";
> -    repo = pname;
> -    rev = "refs/tags/v${version}";
> -    sha256 = "sha256-hUGKOJEDZMK5uhHoevFt1ay6QQEcoN4F8cPxln5uMRo=";
> +  src = fetchPypi {

We can -- it comes from a different repository and is versioned separately (https://github.com/iwalton3/default-shader-pack). I actually started with a separate package for shaders, but found that [jellyfin-mpv-shim](https://github.com/NixOS/nixpkgs/blob/nixos-unstable/pkgs/applications/video/jellyfin-mpv-shim/default.nix) (which uses the same shaders) used `fetchPypi` instead, which includes the shaders as part of a single source, and chose to follow that pattern instead for consistency. Can certainly switch back to Github source and add shaders separately here -- not an issue -- will likely need to add shaders as a separate package to make updating separately possible.
