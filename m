From: "xaverdh" <xaverdh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/systemd-boot: open temporary file in binary mode to avoid ecoding issues
Date: Sat, 27 Feb 2021 19:59:00 +0000
Message-ID: <114582.rc584183844@nixpkgs.nixlore.dev>
In-Reply-To: <114582.rc584175815@nixpkgs.nixlore.dev>
References: <114582@nixpkgs.nixlore.dev> <114582.rc584175815@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/114582#discussion_r584183844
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

Yes, this has to be changed everywhere. Is there better way to do this than prefixing every string with `b`?
I don't see any place where we actually have to use strings..
