From: "lheckemann" <lheckemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] schleuder: init
Date: Tue, 14 Jun 2022 09:21:28 +0000
Message-ID: <162808.rc896585180@nixpkgs.nixlore.dev>
In-Reply-To: <162808.rc889528872@nixpkgs.nixlore.dev>
References: <162808@nixpkgs.nixlore.dev> <162808.rc889528872@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/162808#discussion_r896585180
X-GitHub-Login: lheckemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/mail/schleuder.nix b/nixos/modules/services/mail/schleuder.nix
> @@ -0,0 +1,100 @@
> [...]
> +      # review: does this make sense?
> +      localRecipients = lib.mkIf (cfg.lists != [ ]) cfg.lists;
> +    };
> +    systemd.services = let commonServiceConfig = {
> +      # We would have liked to use DynamicUser, but since the default
> +      # database is SQLite and lives in StateDirectory, and that same
> +      # database needs to be readable from the postfix service, this
> +      # isn't trivial to do.

Oh right, that's on the assumption that the module _doesn't_ set up this user when using DynamicUser. The bind mount is still a problem regardless.
