From: "luochen1990" <luochen1990@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] sleek-grub-theme: init at unstable-2022-06-04
Date: Sun, 10 Sep 2023 08:19:02 +0000
Message-ID: <254329.rc1320720544@nixpkgs.nixlore.dev>
In-Reply-To: <254329.rc1320691967@nixpkgs.nixlore.dev>
References: <254329@nixpkgs.nixlore.dev> <254329.rc1320691967@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/254329#discussion_r1320720544
X-GitHub-Login: luochen1990
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sl/sleek-grub-theme/package.nix b/pkgs/by-name/sl/sleek-grub-theme/package.nix
> @@ -0,0 +1,30 @@
> [...]
> +
> +  banner = "Grub Bootloader";
> +
> +  installPhase = ''
> +    mkdir -p $out/
> +
> +    cp -r 'Sleek theme-dark'/sleek/* $out/
> +    sed -i "s/Grub Bootloader/${banner}/" $out/theme.txt

To make sure the "banner" text is overrideable, 

From the uppersteam's [README](https://github.com/sandesh236/sleek--themes#preview):

> If you want to have a feeling of belonging, You can have your name on grub bootloader.
