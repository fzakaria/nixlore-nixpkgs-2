From: "wucke13" <wucke13@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [WIP] allow extra args to be passed to mkExt4Fs
Date: Tue, 21 Dec 2021 20:20:04 +0000
Message-ID: <151408.rc773419823@nixpkgs.nixlore.dev>
In-Reply-To: <151408.rc772647310@nixpkgs.nixlore.dev>
References: <151408@nixpkgs.nixlore.dev> <151408.rc772647310@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/151408#discussion_r773419823
X-GitHub-Login: wucke13
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/installer/sd-card/sd-image.nix b/nixos/modules/installer/sd-card/sd-image.nix
> @@ -18,12 +18,11 @@ with lib;
> [...]
>      inherit (config.sdImage) storePaths;
> -    compressImage = true;
>      populateImageCommands = config.sdImage.populateRootCommands;
>      volumeLabel = "NIXOS_SD";
>    } // optionalAttrs (config.sdImage.rootPartitionUUID != null) {
>      uuid = config.sdImage.rootPartitionUUID;
> -  });
> +  }) // config.sdImage.makeFsExtraArgs;

Thanks for the lint, however, this code is not present anymore
