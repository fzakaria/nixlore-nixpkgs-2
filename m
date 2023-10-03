From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] darwin.linuxBuilder: Allow specifying different guest architectures
Date: Tue, 03 Oct 2023 14:38:57 +0000
Message-ID: <258502.rc1344231678@nixpkgs.nixlore.dev>
In-Reply-To: <258502.patch.921c9b972518@nixpkgs.nixlore.dev>
References: <258502@nixpkgs.nixlore.dev> <258502.patch.921c9b972518@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/258502#discussion_r1344231678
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

These are already configurable by adding to `modules`, so this seems like pure accidental complexity to me.
