From: "mschuwalow" <mschuwalow@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] darwin.linuxBuilder: Allow specifying different guest architectures
Date: Wed, 04 Oct 2023 12:30:38 +0000
Message-ID: <258502.rc1345718914@nixpkgs.nixlore.dev>
In-Reply-To: <258502.rc1344231678@nixpkgs.nixlore.dev>
References: <258502@nixpkgs.nixlore.dev> <258502.rc1344231678@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/258502#discussion_r1345718914
X-GitHub-Login: mschuwalow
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

There is no other way to configure system afaik, so at least this one is necessary to support this.

Removed hostPkgs but adjusted the settings so users can override it without mkForce, which I think would be bad ux.
