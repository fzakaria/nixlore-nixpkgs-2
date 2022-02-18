From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] droidcam: create desktop item
Date: Fri, 18 Feb 2022 09:28:46 +0000
Message-ID: <160576.rc809818970@nixpkgs.nixlore.dev>
In-Reply-To: <160576.patch.c6f4d0b90baa@nixpkgs.nixlore.dev>
References: <160576@nixpkgs.nixlore.dev> <160576.patch.c6f4d0b90baa@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/160576#discussion_r809818970
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/video/droidcam/default.nix b/pkgs/applications/video/droidcam/default.nix
> @@ -1,8 +1,17 @@
>  { lib, stdenv, fetchFromGitHub
>  , ffmpeg, libjpeg_turbo, gtk3, alsa-lib, speex, libusbmuxd, libappindicator-gtk3
> -, pkg-config
> +, pkg-config, makeDesktopItem
>  }:
>  
> +let
> +  desktopItem = makeDesktopItem {

There is actually a [desktop file](https://github.com/dev47apps/droidcam/blob/00846d3b1547aa80877c42108b7950d94c2aa8b4/droidcam.desktop) in the project. We might want to use that and just patch the paths.
