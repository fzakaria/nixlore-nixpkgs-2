From: "rski" <rski@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/61] go,goBuildModules: bump default go version to 1.18
Date: Thu, 30 Jun 2022 06:01:59 +0000
Message-ID: <179622.rc910637772@nixpkgs.nixlore.dev>
In-Reply-To: <179622.patch.bd2d654f81f2@nixpkgs.nixlore.dev>
References: <179622@nixpkgs.nixlore.dev> <179622.patch.bd2d654f81f2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/179622#discussion_r910637772
X-GitHub-Login: rski
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -2557,7 +2557,9 @@ with pkgs;
>  
>    gopass-summon-provider = callPackage ../tools/security/gopass/summon.nix { };
>  
> -  gosca = callPackage ../development/tools/gosca { };
> +  gosca = callPackage ../development/tools/gosca {

https://github.com/sjas/gosca gosca is also deprecated, archived, also possible candidate for deletion. I'm mostly suggesting deleting packages that won't be made to work upstream with 1.18 because 1.19 is around the corner, at which point 1.17 will no longer be supported. Keeping packages that can't be upgraded (or don't make sense to be upgraded) to work with 1.18 at that point will not be that good.
