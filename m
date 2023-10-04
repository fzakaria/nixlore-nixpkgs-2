From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] darwin.linuxBuilder: Allow specifying different guest architectures
Date: Wed, 04 Oct 2023 15:58:51 +0000
Message-ID: <258502.rc1346117005@nixpkgs.nixlore.dev>
In-Reply-To: <258502.rc1344231678@nixpkgs.nixlore.dev>
References: <258502@nixpkgs.nixlore.dev> <258502.rc1344231678@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/258502#discussion_r1346117005
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/darwin-packages.nix b/pkgs/top-level/darwin-packages.nix
> @@ -223,24 +223,25 @@ impure-cmds // appleSourcePackages // chooseLibs // {
>    discrete-scroll = callPackage ../os-specific/darwin/discrete-scroll { };
>  
>    # See doc/builders/special/darwin-builder.section.md
> -  linux-builder = lib.makeOverridable ({ modules }:
> +  linux-builder = lib.makeOverridable ({ modules, guestSystem, hostPackages }:

> override it without mkForce

:+1: 

> no other way to configure system

Something _should_ be possible. Maybe it gets complicated because of the `nixpkgs.system` -> `nixpkgs.hostPlatform` migration? If so, it might be time to move that migration forward by actually deprecating.
