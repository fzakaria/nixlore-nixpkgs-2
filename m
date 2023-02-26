From: "tomfitzhenry" <tomfitzhenry@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] add boot.initrd.unl0kr
Date: Sun, 26 Feb 2023 13:43:09 +0000
Message-ID: <218441.rc1118088501@nixpkgs.nixlore.dev>
In-Reply-To: <218441.patch.69e24a579c9a@nixpkgs.nixlore.dev>
References: <218441@nixpkgs.nixlore.dev> <218441.patch.69e24a579c9a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/218441#discussion_r1118088501
X-GitHub-Login: tomfitzhenry
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/boot/unl0kr.nix b/nixos/modules/system/boot/unl0kr.nix
> @@ -0,0 +1,100 @@
> [...]
> +      "evdev" # for entering pw
> +      "bochs"
> +    ];
> +
> +    #boot.initrd.services.udev.packages = [ pkgs.libinput.out ];
> +
> +    boot.initrd.systemd = {
> +      storePaths = with pkgs; [

Lots of packages, including some left over from https://github.com/NixOS/nixpkgs/pull/184833

TODO: Reduce these.
