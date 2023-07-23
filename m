From: "wineee" <wineee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] wayfire-plugins-extra: init at 0.7.5; wayfire: refactor
Date: Sun, 23 Jul 2023 07:40:12 +0000
Message-ID: <236041.rc1271399010@nixpkgs.nixlore.dev>
In-Reply-To: <236041.rc1270680499@nixpkgs.nixlore.dev>
References: <236041@nixpkgs.nixlore.dev> <236041.rc1270680499@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/236041#discussion_r1271399010
X-GitHub-Login: wineee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -35813,22 +35813,20 @@ with pkgs;
> [...]
>    weave-gitops = callPackage ../applications/networking/cluster/weave-gitops { };
>  
> +  wayfire = callPackage ../applications/window-managers/wayfire/default.nix {
> +    wlroots = wlroots_0_16;
> +  };
>    wf-config = callPackage ../applications/window-managers/wayfire/wf-config.nix { };
>  
> +  wayfirePlugins = recurseIntoAttrs (

We have defined the `wayfire` package

 > error: attribute 'wayfire.plugins' already defined at /home/rewine/nur/nixpkgs/pkgs/top-level/all-packages.nix:35818:3

Maybe we can rename `wayfire `to `wayfire.default`, but that is strange
