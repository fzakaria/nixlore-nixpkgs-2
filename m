From: "lovesegfault" <lovesegfault@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/console: Allow setting keymap without font
Date: Mon, 25 Apr 2022 21:55:36 +0000
Message-ID: <170131.rc858057823@nixpkgs.nixlore.dev>
In-Reply-To: <170131.patch.18363cad97e9@nixpkgs.nixlore.dev>
References: <170131@nixpkgs.nixlore.dev> <170131.patch.18363cad97e9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/170131#discussion_r858057823
X-GitHub-Login: lovesegfault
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

IMO this was more readable as:
```suggestion
        boot.initrd.systemd.contents = {
          "/etc/vconsole.conf".source = vconsoleConf;
          "/etc/kbd" = lib.mkIf cfg.earlySetup { source = "${consoleEnv config.boot.initrd.systemd.package.kbd}/share"; };
          "/etc/kbd/keymaps" = lib.mkIf (!cfg.earlySetup) { source = "${consoleEnv config.boot.initrd.systemd.package.kbd}/share/keymaps"; };
        };

```
