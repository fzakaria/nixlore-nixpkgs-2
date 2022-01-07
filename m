From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixosImages: add to pkgs
Date: Fri, 07 Jan 2022 09:38:53 +0000
Message-ID: <153551.rc780135775@nixpkgs.nixlore.dev>
In-Reply-To: <153551.patch.fa5098784527@nixpkgs.nixlore.dev>
References: <153551@nixpkgs.nixlore.dev> <153551.patch.fa5098784527@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/153551#discussion_r780135775
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -111,6 +111,16 @@ with pkgs;
>  
>    nix-update-script = callPackage ../common-updater/nix-update.nix { };
>  
> +  ### Push NixOS images into the fixed point

Are they really _inside_ the fixpoint or dangling from it?
They don't use any other value from it than `system`. `pkgsStatic.nixosImages` is wrong; so are the cross sets.
Part of the problem of course is the `nixpkgs.nix` module, which is somewhat mandatory because of its existence in `module-list.nix`; mkForcing `_module.args.pkgs` or settings `nixpkgs.pkgs` is counter to traditional NixOS expectations, but probably ok if you use `assertions` to make sure no ~`nixpkgs.overlays` or~ `nixpkgs.config` are set.
If we insert `pkgs` into the images, which is not a technical problem, we do get a little eval performance improvement, as we evaluate `pkgs` once for all images instead of over and over for each.
