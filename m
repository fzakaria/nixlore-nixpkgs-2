From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/console: detect unicode properly
Date: Sat, 30 Jul 2022 16:10:24 +0000
Message-ID: <183904.rc933853372@nixpkgs.nixlore.dev>
In-Reply-To: <183904.patch.4d6a9a0ba12c@nixpkgs.nixlore.dev>
References: <183904@nixpkgs.nixlore.dev> <183904.patch.4d6a9a0ba12c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/183904#discussion_r933853372
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/config/console.nix b/nixos/modules/config/console.nix
> @@ -139,8 +147,13 @@ in
>          environment.etc.kbd.source = "${consoleEnv pkgs.kbd}/share";
>  
>          boot.initrd.preLVMCommands = mkIf (!config.boot.initrd.systemd.enable) (mkBefore ''
> -          kbd_mode ${if isUnicode then "-u" else "-a"} -C /dev/console
> -          printf "\033%%${if isUnicode then "G" else "@"}" >> /dev/console
> +          if ${isUnicode} ; then
> +            kbd_mode -u -C /dev/console

If only the -u changes we should keep the logic in the nix code
