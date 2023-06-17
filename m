From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/public-inbox: use DynamicUser for readers
Date: Sat, 17 Jun 2023 08:25:32 +0000
Message-ID: <234641.rc1232992634@nixpkgs.nixlore.dev>
In-Reply-To: <234641.rc1232790837@nixpkgs.nixlore.dev>
References: <234641@nixpkgs.nixlore.dev> <234641.rc1232790837@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/234641#discussion_r1232992634
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/mail/public-inbox.nix b/nixos/modules/services/mail/public-inbox.nix
> @@ -562,15 +571,22 @@ in
>                ls -1 "$inbox" | grep -q '^xap' ||
>                ${cfg.package}/bin/public-inbox-index "$inbox"
>              done
> +
> +            # Older versions of the module did not make inboxes group-readable.
> +            # chmod -R g+r ${stateDir}/inboxes

Oops, that must have been from when I was testing if it was necessary.
