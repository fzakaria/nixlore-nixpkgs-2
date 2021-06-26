From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] installation-cd-base.nix: Add 'live.nixos.passwd' boot option
Date: Sat, 26 Jun 2021 14:36:28 +0000
Message-ID: <107626.rc659175309@nixpkgs.nixlore.dev>
In-Reply-To: <107626.patch.2e4849b84104@nixpkgs.nixlore.dev>
References: <107626@nixpkgs.nixlore.dev> <107626.patch.2e4849b84104@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107626#discussion_r659175309
X-GitHub-Login: Mic92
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

Our cloud-init integration should allow to set a password: https://cloudinit.readthedocs.io/en/latest/topics/examples.html
We have cloud-init enabled in various cloud image profiles. What is your workflow for changing kernel arguments on headless machines? I think this deserves some documentation. Maybe it should be even generalized to `nixos.password` and be put into its own module and enabled here.
