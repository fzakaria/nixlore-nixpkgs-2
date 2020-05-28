From: "andir" <andir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] matrix-appservice-irc: init at 0.17.1
Date: Thu, 28 May 2020 20:03:11 +0000
Message-ID: <89106.rc432091865@nixpkgs.nixlore.dev>
In-Reply-To: <89106.patch.fd424c9105ed@nixpkgs.nixlore.dev>
References: <89106@nixpkgs.nixlore.dev> <89106.patch.fd424c9105ed@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/89106#discussion_r432091865
X-GitHub-Login: andir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/matrix-appservice-irc.nix b/nixos/modules/services/misc/matrix-appservice-irc.nix
> @@ -0,0 +1,121 @@
> [...]
> +      description = "The port to listen on";
> +      default = 8009;
> +    };
> +
> +    needBindingCap = mkOption {
> +      type = bool;
> +      description = "Whether the daemon needs to bind to ports less than 1024 (e.g. for the ident service)";
> +      default = false;

Shouldn't the default depend on the selected port? `default = cfg.port < 1024`
