From: "ju1m" <ju1m@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] Update public-inbox to 1.8.0 and add systemd services
Date: Thu, 15 Apr 2021 18:16:28 +0000
Message-ID: <104457.rc614292567@nixpkgs.nixlore.dev>
In-Reply-To: <104457.rc532108771@nixpkgs.nixlore.dev>
References: <104457@nixpkgs.nixlore.dev> <104457.rc532108771@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/104457#discussion_r614292567
X-GitHub-Login: ju1m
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

Nice catch! Regarding the `ls | grep` the comment is just below. I'll put it above.
