From: "siraben" <siraben@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] ogre: 1.12.1 -> 1.12.9, cegui: enable build on darwin
Date: Mon, 04 Apr 2022 02:49:41 +0000
Message-ID: <99727.rc841332151@nixpkgs.nixlore.dev>
In-Reply-To: <99727.rc531807388@nixpkgs.nixlore.dev>
References: <99727@nixpkgs.nixlore.dev> <99727.rc531807388@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/99727#discussion_r841332151
X-GitHub-Login: siraben
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/ogre/1.10.x.nix b/pkgs/development/libraries/ogre/1.10.x.nix
> @@ -6,7 +6,20 @@
>  , libXxf86vm, libICE
>  , libXrender
>  , withNvidiaCg ? false, nvidia_cg_toolkit
> -, withSamples ? false }:
> +, withSamples ? false
> +, writeScriptBin
> +, rsync
> +, libobjc

This is needed because the build fails when it could not find `libobjc`.
