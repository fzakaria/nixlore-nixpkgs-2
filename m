From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/systemd-boot: create boot entries for specialisations
Date: Mon, 04 Jan 2021 08:40:39 +0000
Message-ID: <108338.rc551178695@nixpkgs.nixlore.dev>
In-Reply-To: <108338.patch.13fad0f81b2b@nixpkgs.nixlore.dev>
References: <108338@nixpkgs.nixlore.dev> <108338.patch.13fad0f81b2b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108338#discussion_r551178695
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/boot/loader/systemd-boot/systemd-boot-builder.py b/nixos/modules/system/boot/loader/systemd-boot/systemd-boot-builder.py
> @@ -42,24 +49,26 @@ def system_dir(profile, generation):
>  efi /efi/memtest86/BOOTX64.efi
>  """
>  
> -def write_loader_conf(profile, generation):
> +def generation_conf_filename(profile, generation, specialisation):
> +    profile_part = f"-{profile}" if profile else ""
> +    specialisation_part = f"-specialisation-{specialisation}" if specialisation else ""

About style, maybe use ".".join([...]) instead?
