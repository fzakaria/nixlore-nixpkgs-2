From: "lovesegfault" <lovesegfault@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [WIP] allow extra args to be passed to mkExt4Fs
Date: Mon, 20 Dec 2021 20:25:03 +0000
Message-ID: <151408.rc772647310@nixpkgs.nixlore.dev>
In-Reply-To: <151408.patch.3cac7e52af50@nixpkgs.nixlore.dev>
References: <151408@nixpkgs.nixlore.dev> <151408.patch.3cac7e52af50@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/151408#discussion_r772647310
X-GitHub-Login: lovesegfault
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

IMHO this should be `config.sdImage.makeFsArgs // { ... } // optionalAttrs ...`. Should make it slightly harder for people to shoot themselves in the foot.
