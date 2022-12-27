From: "winterqt" <winterqt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] darwin.builder: Fix gratuitous rebuilds
Date: Tue, 27 Dec 2022 04:22:11 +0000
Message-ID: <207902.rc1057431529@nixpkgs.nixlore.dev>
In-Reply-To: <207902.rc1057422644@nixpkgs.nixlore.dev>
References: <207902@nixpkgs.nixlore.dev> <207902.rc1057422644@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/207902#discussion_r1057431529
X-GitHub-Login: winterqt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/profiles/macos-builder.nix b/nixos/modules/profiles/macos-builder.nix
> @@ -93,7 +93,12 @@ in
>          };
>        });
>  
> -  system.stateVersion = "22.05";
> +  system = {
> +    # To prevent gratuitous rebuilds on each change to Nixpkgs
> +    nixos.revision = null;

Looks like it's totally valid for it to be null, but not sure if we'd prefer that or a dummy string: https://github.com/NixOS/nixpkgs/blob/8bb14f1fed95b1a9467a7e6e5a00d24682bf4803/nixos/modules/misc/version.nix#L76-L81
