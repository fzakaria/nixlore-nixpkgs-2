From: "ners" <ners@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/azure: add contents module option
Date: Sun, 08 Oct 2023 17:06:24 +0000
Message-ID: <244364.rc1349747509@nixpkgs.nixlore.dev>
In-Reply-To: <244364.rc1321185516@nixpkgs.nixlore.dev>
References: <244364@nixpkgs.nixlore.dev> <244364.rc1321185516@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/244364#discussion_r1349747509
X-GitHub-Login: ners
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/virtualisation/azure-image.nix b/nixos/modules/virtualisation/azure-image.nix
> @@ -16,6 +16,13 @@ in
>          Size of disk image. Unit is MB.
>        '';
>      };
> +    virtualisation.azureImage.contents = mkOption {
> +      type = with types; listOf attrs;
> +      default = [ ];
> +      description = lib.mdDoc ''
> +        Extra contents to add to the image.

I don't know if «store closures» is any better for new users...

I'm calling an underlying image utility that calls this `contents`. `pkgs.dockerTools` also calls it `contents`. Maybe we should do a mini RFC to rename these options tree-wide?
