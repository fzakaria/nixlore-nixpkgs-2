From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gemrb: vlc is only needed on mac
Date: Sun, 27 Jun 2021 15:48:45 +0000
Message-ID: <128276.rc659340794@nixpkgs.nixlore.dev>
In-Reply-To: <128276.patch.14ec3c0a82dc@nixpkgs.nixlore.dev>
References: <128276@nixpkgs.nixlore.dev> <128276.patch.14ec3c0a82dc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/128276#discussion_r659340794
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/gemrb/default.nix b/pkgs/games/gemrb/default.nix
> @@ -20,6 +20,10 @@ let
>    backend =
>      if (stdenv.isx86_32 || stdenv.isx86_64) then "OpenGL" else "GLES";
>  
> +  withVLC = stdenv.isDarwin;

This should be moved to inputs.
