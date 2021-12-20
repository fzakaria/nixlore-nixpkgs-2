From: "andir" <andir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/home-assistant: reload the daemon when configuration changed
Date: Mon, 20 Dec 2021 12:57:44 +0000
Message-ID: <151241.rc772342990@nixpkgs.nixlore.dev>
In-Reply-To: <151241.rc771871657@nixpkgs.nixlore.dev>
References: <151241@nixpkgs.nixlore.dev> <151241.rc771871657@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/151241#discussion_r772342990
X-GitHub-Login: andir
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

Unfortunately the reloadIfChanged feature isn't really documented well (or correct). My current working theory is that the `restartIfChanged` list *is an additional list of restart triggers* and the `reloadIfChanged` boolean switches to reloading instead of restarting *when the list changes*. Meaning that it actually does exactly what we want in this case. The naming of these options is very unfortunate but I think it is working as expected.

I'll see if I can get this deployed tonight and give it some real-world testing as well was writing a VM test for the restartIfChanged semantics.
