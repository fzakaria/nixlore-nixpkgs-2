From: "Flakebi" <Flakebi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/plymouth: Add systemd stage 1 support
Date: Mon, 23 May 2022 09:09:01 +0000
Message-ID: <170136.rc879202976@nixpkgs.nixlore.dev>
In-Reply-To: <170136.patch.acca3f4b812c@nixpkgs.nixlore.dev>
References: <170136@nixpkgs.nixlore.dev> <170136.patch.acca3f4b812c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/170136#discussion_r879202976
X-GitHub-Login: Flakebi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/boot/plymouth.nix b/nixos/modules/system/boot/plymouth.nix
> @@ -198,18 +282,18 @@ in
>        EOF
>      '';
>  
> -    boot.initrd.extraUtilsCommandsTest = ''
> +    boot.initrd.extraUtilsCommandsTest = mkIf (!config.boot.initrd.enable) ''

Is this option (here and below) supposed to be `!config.boot.initrd.enable` or `!config.boot.initrd.systemd.enable`?
(I don’t get a plymouth bootsplash anymore since my latest update)
