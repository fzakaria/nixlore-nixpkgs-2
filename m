From: "dasJ" <dasJ@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/console: Allow setting keymap without font
Date: Sat, 30 Apr 2022 09:22:22 +0000
Message-ID: <170131.rc862334639@nixpkgs.nixlore.dev>
In-Reply-To: <170131.rc858057823@nixpkgs.nixlore.dev>
References: <170131@nixpkgs.nixlore.dev> <170131.rc858057823@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/170131#discussion_r862334639
X-GitHub-Login: dasJ
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/config/console.nix b/nixos/modules/config/console.nix
> @@ -148,10 +148,9 @@ in
> [...]
>  
> -        boot.initrd.systemd.contents = {
> -          "/etc/kbd".source = "${consoleEnv config.boot.initrd.systemd.package.kbd}/share";
> -          "/etc/vconsole.conf".source = vconsoleConf;
> -        };
> +        boot.initrd.systemd.contents."/etc/vconsole.conf".source = vconsoleConf;
> +        boot.initrd.systemd.contents."/etc/kbd" = lib.mkIf cfg.earlySetup { source = "${consoleEnv config.boot.initrd.systemd.package.kbd}/share"; };
> +        boot.initrd.systemd.contents."/etc/kbd/keymaps" = lib.mkIf (!cfg.earlySetup) { source = "${consoleEnv config.boot.initrd.systemd.package.kbd}/share/keymaps"; };

Like this? Added a comment as well
