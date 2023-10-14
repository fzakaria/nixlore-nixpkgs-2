From: "ElvishJerricco" <ElvishJerricco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] add boot.initrd.unl0kr
Date: Sat, 14 Oct 2023 05:29:48 +0000
Message-ID: <218441.rc1359174980@nixpkgs.nixlore.dev>
In-Reply-To: <218441.rc1329425070@nixpkgs.nixlore.dev>
References: <218441@nixpkgs.nixlore.dev> <218441.rc1329425070@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/218441#discussion_r1359174980
X-GitHub-Login: ElvishJerricco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/boot/unl0kr.nix b/nixos/modules/system/boot/unl0kr.nix
> @@ -0,0 +1,93 @@
> [...]
> +    boot.initrd.systemd = {
> +      storePaths = with pkgs; [
> +        gnugrep
> +        libinput
> +        xkeyboard_config
> +        systemd
> +        unl0kr
> +      ];

@tomfitzhenry I still think these need to be reduced further. As is, you're including things like manpages. Like maybe just the `/bin` subdirectories or something like that.
