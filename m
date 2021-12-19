From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/home-assistant: reload the daemon when configuration changed
Date: Sun, 19 Dec 2021 02:04:15 +0000
Message-ID: <151241.rc771886169@nixpkgs.nixlore.dev>
In-Reply-To: <151241.rc771871657@nixpkgs.nixlore.dev>
References: <151241@nixpkgs.nixlore.dev> <151241.rc771871657@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/151241#discussion_r771886169
X-GitHub-Login: aanderse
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

What? With `reloadIfChanged`? I'm pretty sure it never used to... That is great.

ping @dasJ who is really deep into the switching script right now.
ping @mweinelt who maybe thought this wasn't the case?
