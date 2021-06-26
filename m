From: "roedals" <roedals@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] installation-cd-base.nix: Add 'live.nixos.passwd' boot option
Date: Sat, 26 Jun 2021 16:03:04 +0000
Message-ID: <107626.rc659184212@nixpkgs.nixlore.dev>
In-Reply-To: <107626.rc659175309@nixpkgs.nixlore.dev>
References: <107626@nixpkgs.nixlore.dev> <107626.rc659175309@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107626#discussion_r659184212
X-GitHub-Login: roedals
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/installer/cd-dvd/installation-cd-base.nix b/nixos/modules/installer/cd-dvd/installation-cd-base.nix
> @@ -30,5 +30,16 @@ with lib;
>    # Add Memtest86+ to the CD.
>    boot.loader.grub.memtest86.enable = true;
> 
> +  boot.postBootCommands = ''
> +    for o in $(</proc/cmdline); do
> +      case "$o" in
> +        live.nixos.passwd=*)

This is specifically for the normal installation image, to aid in debugging if, for example, your GPU drivers don't work out of the box (without having to recompile the installation medium with a pre-configured password). But the machine isn't (necessarily) headless. In the end I was able to install from Plasma using a custom kernel command line option `pci=noats` (which I can set because the GPU only stops working after AMD drivers are loaded). I wouldn't have been able to figure out what the problem was without an interactive shell, and using this I could get an interactive shell over SSH.
