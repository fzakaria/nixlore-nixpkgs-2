From: "shyim" <shyim@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] coder: fix web frontend building
Date: Tue, 27 Dec 2022 21:41:14 +0000
Message-ID: <197613.rc1057927161@nixpkgs.nixlore.dev>
In-Reply-To: <197613.rc1057923132@nixpkgs.nixlore.dev>
References: <197613@nixpkgs.nixlore.dev> <197613.rc1057923132@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/197613#discussion_r1057927161
X-GitHub-Login: shyim
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/coder.nix b/nixos/modules/services/web-apps/coder.nix
> @@ -0,0 +1,172 @@
> [...]
> +        Restart = "on-failure";
> +        ExecStart = "${cfg.package}/bin/coder server";
> +        User = cfg.user;
> +        Group = cfg.group;
> +      };
> +    };
> +
> +    services.postgresql = {

Like to an option to configure the postgres user and database name?
