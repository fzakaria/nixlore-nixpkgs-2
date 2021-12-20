From: "dasJ" <dasJ@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/home-assistant: reload the daemon when configuration changed
Date: Mon, 20 Dec 2021 12:52:57 +0000
Message-ID: <151241.rc772339872@nixpkgs.nixlore.dev>
In-Reply-To: <151241.rc771871657@nixpkgs.nixlore.dev>
References: <151241@nixpkgs.nixlore.dev> <151241.rc771871657@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/151241#discussion_r772339872
X-GitHub-Login: dasJ
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/home-assistant.nix b/nixos/modules/services/misc/home-assistant.nix
> @@ -238,20 +238,38 @@ in {
> [...]
> +        ln -s /etc/home-assitant/ui-lovelace.yaml "${cfg.configDir}/ui-lovelace.yaml"
>        '');
> +
> +      restartTriggers = [
> +        configFile
> +        lovelaceConfigFile
> +      ];
> +      reloadIfChanged = true;

I looked at the code now. I have really no idea why that works. Are you 100% sure it gets reloaded once and restarted the second time and it's not hass restarting itself? Printing the switch-to-configuration.pl call should explain what it's asking systemd to do
