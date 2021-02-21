From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/console: fix console setting reloading
Date: Sun, 21 Feb 2021 09:33:50 +0000
Message-ID: <113804.rc579779153@nixpkgs.nixlore.dev>
In-Reply-To: <113804.rc579711556@nixpkgs.nixlore.dev>
References: <113804@nixpkgs.nixlore.dev> <113804.rc579711556@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113804#discussion_r579779153
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/config/console.nix b/nixos/modules/config/console.nix
> @@ -144,11 +144,16 @@ in
> [...]
> +          { description = "Reset console on configuration changes";
> +            wantedBy = [ "multi-user.target" ];
>              restartTriggers = [ vconsoleConf consoleEnv ];
> +            reloadIfChanged = true;
> +            serviceConfig =
> +              { RemainAfterExit = true;
> +                ExecStart = "${pkgs.coreutils}/bin/true";
> +                ExecReload = "${pkgs.systemd}/bin/systemctl restart systemd-vconsole-setup";

Thanks, I wasn't aware it could be an issue.
