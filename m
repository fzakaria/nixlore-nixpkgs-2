From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] Update public-inbox to 1.8.0 and add systemd services
Date: Sat, 28 Nov 2020 21:30:53 +0000
Message-ID: <104457.rc532108771@nixpkgs.nixlore.dev>
In-Reply-To: <104457.patch.c646d375d3a2@nixpkgs.nixlore.dev>
References: <104457@nixpkgs.nixlore.dev> <104457.patch.c646d375d3a2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/104457#discussion_r532108771
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/mail/public-inbox.nix b/nixos/modules/services/mail/public-inbox.nix
> @@ -0,0 +1,569 @@
> [...]
> +                # Config is inherited by each epoch repository,
> +                # so just needs to be set for all.git.
> +                ${pkgs.git}/bin/git config core.sharedRepository 0640
> +              fi
> +            '') cfg.inboxes)}
> +
> +            for inbox in ${stateDir}/inboxes/*/; do
> +              ls -1 "$inbox" | grep -q '^xap' && continue

The `for` probably fails if there are no inboxes, should probably set `nullglob` to prevent this

And the `ls | grep` construct can probably use a comment
