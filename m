From: "happysalada" <happysalada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Lemmy module with database
Date: Mon, 27 Sep 2021 10:34:38 +0000
Message-ID: <139174.rc716566535@nixpkgs.nixlore.dev>
In-Reply-To: <139174.rc715955718@nixpkgs.nixlore.dev>
References: <139174@nixpkgs.nixlore.dev> <139174.rc715955718@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/139174#discussion_r716566535
X-GitHub-Login: happysalada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/lemmy.nix b/nixos/modules/services/web-apps/lemmy.nix
> @@ -0,0 +1,142 @@
> [...]
> +        StateDirectory = "lemmy";
> +
> +        ExecStart = "${pkgs.lemmy-server}/bin/lemmy_server";
> +      };
> +    };
> +
> +    # TODO: make this configurable
> +    systemd.services.lemmy-postgresql = {

adding another one shot service to make sure the /var/lib/lemmy is there feels a little cumbersome. Would that justify a use of sudo here ?
