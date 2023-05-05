From: "rrix" <rrix@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] koreader: 2022.08 -> 2023.04
Date: Fri, 05 May 2023 19:06:58 +0000
Message-ID: <229766.rc1186420199@nixpkgs.nixlore.dev>
In-Reply-To: <229766.rc1185784387@nixpkgs.nixlore.dev>
References: <229766@nixpkgs.nixlore.dev> <229766.rc1185784387@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/229766#discussion_r1186420199
X-GitHub-Login: rrix
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/koreader/default.nix b/pkgs/applications/misc/koreader/default.nix
> @@ -10,15 +10,25 @@
>  , SDL2
>  , noto-fonts
>  , nerdfonts }:
> -let font-droid = nerdfonts.override { fonts = [ "DroidSansMono" ]; };
> +let
> +  font-droid = nerdfonts.override { fonts = [ "DroidSansMono" ]; };
> +
> +  patchedLuajit = luajit.overrideAttrs (old: old // {

oh, i didn't know this; so it only overrides the attributes which were set? my internal model has been that it overrides the entire attrset!
