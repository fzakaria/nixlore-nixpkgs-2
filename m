From: "lukegb" <lukegb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/systemd-boot: create boot entries for specialisations
Date: Sat, 09 Jan 2021 04:48:59 +0000
Message-ID: <108338.rc554290972@nixpkgs.nixlore.dev>
In-Reply-To: <108338.rc551178695@nixpkgs.nixlore.dev>
References: <108338@nixpkgs.nixlore.dev> <108338.rc551178695@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108338#discussion_r554290972
X-GitHub-Login: lukegb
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

I kept the `-`, but did a join instead, which I think is a bit clearer.
