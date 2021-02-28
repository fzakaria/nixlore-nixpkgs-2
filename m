From: "xaverdh" <xaverdh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/systemd-boot: open temporary file in binary mode to avoid ecoding issues
Date: Sun, 28 Feb 2021 08:41:07 +0000
Message-ID: <114582.rc584260333@nixpkgs.nixlore.dev>
In-Reply-To: <114582.rc584175815@nixpkgs.nixlore.dev>
References: <114582@nixpkgs.nixlore.dev> <114582.rc584175815@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/114582#discussion_r584260333
X-GitHub-Login: xaverdh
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

Ah the file name is never used for actually displaying the entry (as per the [spec](https://systemd.io/BOOT_LOADER_SPECIFICATION/)), right?
So we can just use any encoding we like really, something like [this](https://github.com/acg/python-percentcoding) maybe.
