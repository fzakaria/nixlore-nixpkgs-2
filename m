From: "samueldr" <samueldr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [WIP] allow extra args to be passed to mkExt4Fs
Date: Mon, 20 Dec 2021 21:01:25 +0000
Message-ID: <151408.rc772665891@nixpkgs.nixlore.dev>
In-Reply-To: <151408.patch.3cac7e52af50@nixpkgs.nixlore.dev>
References: <151408@nixpkgs.nixlore.dev> <151408.patch.3cac7e52af50@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/151408#discussion_r772665891
X-GitHub-Login: samueldr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/installer/sd-card/sd-image.nix b/nixos/modules/installer/sd-card/sd-image.nix
> @@ -18,12 +18,11 @@ with lib;
>  let
>    rootfsImage = pkgs.callPackage ../../../lib/make-ext4-fs.nix ({
>      inherit (config.sdImage) storePaths;
> -    compressImage = true;

It should have been possible to fix with this: 
```
    compressImage = config.sdImage.compressImage;
```
