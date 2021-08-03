From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/boot-media: soft-force entire fs layout
Date: Tue, 03 Aug 2021 23:11:56 +0000
Message-ID: <132583.rc682160532@nixpkgs.nixlore.dev>
In-Reply-To: <132583.patch.9e42d02047fe@nixpkgs.nixlore.dev>
References: <132583@nixpkgs.nixlore.dev> <132583.patch.9e42d02047fe@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/132583#discussion_r682160532
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/installer/cd-dvd/iso-image.nix b/nixos/modules/installer/cd-dvd/iso-image.nix
> @@ -615,92 +615,94 @@ in
>  
>    };
>  
> -  config = {
> -    assertions = [
> +  # store them in lib so we can mkImageMediaOverride the
> +  # entire file system layout in installation media (only)

Could you explain why this isn't a module? Maybe it could still be a function returning a module if that's clearer. Not sure. Maybe someone else has a preference?
