From: "stackshadow" <stackshadow@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] code-server: init code-server-module
Date: Mon, 30 Aug 2021 17:24:37 +0000
Message-ID: <135601.rc698669607@nixpkgs.nixlore.dev>
In-Reply-To: <135601.rc698037515@nixpkgs.nixlore.dev>
References: <135601@nixpkgs.nixlore.dev> <135601.rc698037515@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/135601#discussion_r698669607
X-GitHub-Login: stackshadow
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/code-server.nix b/nixos/modules/services/web-apps/code-server.nix
> @@ -0,0 +1,109 @@
> [...]
> +    in {
> +      description = "VSCode server";
> +      wantedBy = [ "multi-user.target" ];
> +      after = [ "network-online.target" ];
> +      path = cfg.packages;
> +      environment = {
> +        HASHED_PASSWORD = "${cfg.hashedPassword}";
> +        PKG_CONFIG_PATH = "/run/current-system/sw/lib/pkgconfig";

Done, env-vars for code-server can now be added by `extra-environment`-option
