From: "roedals" <roedals@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] installation-cd-base.nix: Add 'live.nixos.passwd' boot option
Date: Sat, 03 Jul 2021 07:50:05 +0000
Message-ID: <107626.rc663333195@nixpkgs.nixlore.dev>
In-Reply-To: <107626.rc659175309@nixpkgs.nixlore.dev>
References: <107626@nixpkgs.nixlore.dev> <107626.rc659175309@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107626#discussion_r663333195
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

Is this okay? I didn't find any other places in the manual to document it.
