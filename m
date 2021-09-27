From: "happysalada" <happysalada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Lemmy module with database
Date: Mon, 27 Sep 2021 10:32:38 +0000
Message-ID: <139174.rc716565269@nixpkgs.nixlore.dev>
In-Reply-To: <139174.rc715955718@nixpkgs.nixlore.dev>
References: <139174@nixpkgs.nixlore.dev> <139174.rc715955718@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/139174#discussion_r716565269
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

The problem I ran into is that if you don't run it as the `lemmy` user, then `/var/lib/lemmy` does not exist.
Perhaps we need to add another step before to make sure the /var/lib/lemmy exists ?
Or potentially give up `DynamicUser`
