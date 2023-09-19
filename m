From: "ElvishJerricco" <ElvishJerricco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] add boot.initrd.unl0kr
Date: Tue, 19 Sep 2023 00:46:48 +0000
Message-ID: <218441.rc1329425070@nixpkgs.nixlore.dev>
In-Reply-To: <218441.patch.69e24a579c9a@nixpkgs.nixlore.dev>
References: <218441@nixpkgs.nixlore.dev> <218441.patch.69e24a579c9a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/218441#discussion_r1329425070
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

These should probably be minimized, if possible. Like ideally we would be overriding `unl0kr` or whatever needs `systemd` to use `config.boot.initrd.systemd.package` instead. And only the files specifically needed from these other packages would be listed here.
