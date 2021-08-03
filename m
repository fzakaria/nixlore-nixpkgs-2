From: "blaggacao" <blaggacao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/boot-media: soft-force entire fs layout
Date: Tue, 03 Aug 2021 23:49:15 +0000
Message-ID: <132583.rc682173806@nixpkgs.nixlore.dev>
In-Reply-To: <132583.rc682160532@nixpkgs.nixlore.dev>
References: <132583@nixpkgs.nixlore.dev> <132583.rc682160532@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/132583#discussion_r682173806
X-GitHub-Login: blaggacao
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

I was just looking for a way of how to _borrow_ otherwise _owned_ data to a downstream module. I think `config.lib` is best suited for this vertical bush radio. Although the `lib` is and has been a misnomer.
