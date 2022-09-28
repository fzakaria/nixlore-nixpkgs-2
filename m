From: "unbel13ver" <unbel13ver@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib/systems/default.nix: add efiArch suffixes
Date: Wed, 28 Sep 2022 08:53:49 +0000
Message-ID: <193175.rc982133256@nixpkgs.nixlore.dev>
In-Reply-To: <193175.rc981323718@nixpkgs.nixlore.dev>
References: <193175@nixpkgs.nixlore.dev> <193175.rc981323718@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/193175#discussion_r982133256
X-GitHub-Login: unbel13ver
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/installer/cd-dvd/iso-image.nix b/nixos/modules/installer/cd-dvd/iso-image.nix
> @@ -53,6 +53,8 @@ let
>        image = "/boot/${config.system.boot.loader.kernelFile}";
>        initrd = "/boot/initrd";
>      };
> +
> +  targetArch = (config.boot.loader.grub.forcei686 ? "ia32") or stdenv.hostPlatform.efiArch;

Hmm, interesting... I tested that and it has worked... But your option is more "readable", so let's use it.
