From: "stackshadow" <stackshadow@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] code-server: init code-server-module
Date: Mon, 30 Aug 2021 16:18:07 +0000
Message-ID: <135601.rc698623973@nixpkgs.nixlore.dev>
In-Reply-To: <135601.rc698037294@nixpkgs.nixlore.dev>
References: <135601@nixpkgs.nixlore.dev> <135601.rc698037294@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/135601#discussion_r698623973
X-GitHub-Login: stackshadow
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/code-server.nix b/nixos/modules/services/web-apps/code-server.nix
> @@ -0,0 +1,109 @@
> [...]
> +    users.users.code-server =
> +      mkIf (config.services.code-server.user == "code-server") {
> +        isNormalUser = true;
> +        createHome = true;
> +        description = "code-server user";
> +        home = "/home/code-server";
> +        extraGroups = cfg.groups;
> +        shell = pkgs.zsh;

Right, better not to use thinks that i personally prefer :)
