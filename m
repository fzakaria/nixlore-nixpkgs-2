From: "miallo" <miallo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/systemd-boot: open temporary file in binary mode to avoid ecoding issues
Date: Sun, 28 Feb 2021 10:03:23 +0000
Message-ID: <114582.rc584270508@nixpkgs.nixlore.dev>
In-Reply-To: <114582.rc584175815@nixpkgs.nixlore.dev>
References: <114582@nixpkgs.nixlore.dev> <114582.rc584175815@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/114582#discussion_r584270508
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

You are totally right - the filename is not used for display.

Something I didn't quite get in the spec was, that it said
> For other systems [...] $BOOT must be a VFAT (16 or 32) file system. Applications accessing $BOOT should hence **not assume** that fancier file system features such as symlinks, hardlinks, access control or **case sensitivity** are supported.

and a couple of lines later:
> In order to maximize compatibility [...], file names shall be chosen from a restricted character set: ASCII **upper and lower case characters**, digits, “+”, “-“, “_” and “.”. 

Why does the spec allow upper AND lowercase letters in the filename, if the FS is assumed to be case insensitive? I know far too little about filesystems to answer this, but think that the boot-menu also currently has problems with having two profiles like `test` and `Test` simultaneously. And I don't think we can resolve this if we include the "real" profile name as the differentiating feature in the filename (or we limit the available characters drastically).

My first thought when reading the spec was, to take `basename $(readlink $profile)` (so the hash part of the `/nix/store/` path) as a uniq, non-colliding filename. Including the store-hash would minimize the risk of colisions (e.g. currently if there are two parallel NixOS installs on one machine). But that also doesn't quite work: two profiles can be symlinked to the same actual generation. But I wonder if we could just hash the profile-name (maybe only if not `system`) and append it to the store-path (hashing for keeping the profile-name completely free of limitations)?
