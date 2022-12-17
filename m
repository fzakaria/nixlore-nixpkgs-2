From: "fufexan" <fufexan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] catppuccin-gtk: 0.2.7 -> 0.4.1
Date: Sat, 17 Dec 2022 12:04:24 +0000
Message-ID: <205364.rc1051390435@nixpkgs.nixlore.dev>
In-Reply-To: <205364.rc1051189958@nixpkgs.nixlore.dev>
References: <205364@nixpkgs.nixlore.dev> <205364.rc1051189958@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/205364#discussion_r1051390435
X-GitHub-Login: fufexan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/data/themes/catppuccin-gtk/default.nix b/pkgs/data/themes/catppuccin-gtk/default.nix
> @@ -4,64 +4,81 @@
> [...]
>    src = fetchFromGitHub {
>      repo = "gtk";
>      owner = "catppuccin";
> -    rev = "v-${version}";
> -    sha256 = "sha256-oTAfURHMWqlKHk4CNz5cn6vO/7GmQJM2rXXGDz2e+0w=";
> +    rev = "v${version}";
> +    sha256 = "sha256-OFJeuwRBjqIGdP1vPX431DtpkPYZPgvUw3KFBrIsWnE=";
> +    fetchSubmodules = true;

I've tried doing this
```nix
  postUnpack = ''
    rmdir source/colloid || true
    cp -r ${colloid-gtk-theme.src} source/colloid
  '';
```
but it gives me this error
```sh
error: builder for '/nix/store/1sk85q8m7azmfs082m26x55cwddaci81-catppuccin-gtk-0.4.0.drv' failed with exit code 4;
       last 7 log lines:
       > unpacking sources
       > unpacking source archive /nix/store/pp6kilw980ld5b2b3ynd1p6a7q8mqh2a-source
       > source root is source
       > patching sources
       > patching script interpreter paths in colloid/clean-old-theme.sh colloid/install.sh
       > colloid/clean-old-theme.sh: interpreter directive changed from "#! /usr/bin/env bash" to "/nix/store/dsd5gz46hdbdk2rfdimqddhq6m8m8fqs-bash-5.1-p16/bin/bash"
       > sed: couldn't open temporary file colloid/sedUIbA0Q: Permission denied
```
EDIT: added `chmod +w source/colloid` and it gives me this instead
```sh
catppuccin-gtk> Recoloring to suit catppuccin theme
catppuccin-gtk> Traceback (most recent call last):
catppuccin-gtk>   File "/build/source/install.py", line 90, in <module>
catppuccin-gtk>     filename = create_theme(flavors, accents, args.dest,
catppuccin-gtk>   File "/build/source/scripts/create_theme.py", line 24, in create_theme
catppuccin-gtk>     recolor(ctp_colors[type], accent)
catppuccin-gtk>   File "/build/source/scripts/recolor.py", line 37, in recolor
catppuccin-gtk>     replacetext(f"{work_dir}/install.sh", "Colloid", theme_name)
catppuccin-gtk>   File "/build/source/scripts/utils.py", line 20, in replacetext
catppuccin-gtk>     with open(file_name, 'r+') as f:
catppuccin-gtk> PermissionError: [Errno 13] Permission denied: '/build/source/colloid/install.sh'
```
