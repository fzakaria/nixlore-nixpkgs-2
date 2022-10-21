From: "LunNova" <LunNova@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] xdg-utils,nixos/xdg/portal: implement workaround for opening programs from FHS envs or wrappers reliably
Date: Fri, 21 Oct 2022 23:27:11 +0000
Message-ID: <197118.rc1002254890@nixpkgs.nixlore.dev>
In-Reply-To: <197118.rc1002227696@nixpkgs.nixlore.dev>
References: <197118@nixpkgs.nixlore.dev> <197118.rc1002227696@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/197118#discussion_r1002254890
X-GitHub-Login: LunNova
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/X11/xdg-utils/default.nix b/pkgs/tools/X11/xdg-utils/default.nix
> @@ -30,6 +32,8 @@ stdenv.mkDerivation rec {
>      sha256 = "sha256-8PtXfI8hRneEpnUvIV3M+6ACjlkx0w/NEiJFdGbbHnQ=";
>    };
>  
> +  patches = lib.optional withPortalPatch ./use-portal.patch;

Portal also works outside of FHS eg with wrappers setting LD_LIBRARY_PATH so not sure about renaming it.
