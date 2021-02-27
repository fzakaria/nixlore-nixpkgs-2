From: "miallo" <miallo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/systemd-boot: open temporary file in binary mode to avoid ecoding issues
Date: Sat, 27 Feb 2021 23:40:24 +0000
Message-ID: <114582.rc584205887@nixpkgs.nixlore.dev>
In-Reply-To: <114582.rc584175815@nixpkgs.nixlore.dev>
References: <114582@nixpkgs.nixlore.dev> <114582.rc584175815@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/114582#discussion_r584205887
X-GitHub-Login: miallo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/boot/loader/systemd-boot/systemd-boot-builder.py b/nixos/modules/system/boot/loader/systemd-boot/systemd-boot-builder.py
> @@ -105,7 +105,7 @@ def write_entry(profile, generation, machine_id):
>  
>      with open("%s/kernel-params" % (generation_dir)) as params_file:
>          kernel_params = kernel_params + params_file.read()
> -    with open(tmp_path, 'w') as f:
> +    with open(tmp_path, 'wb') as f:

It could be that this would resolve the undisplayed non-ASCII characters in the boot menu, though :thinking: But I don't know if the menu supports them at all...
