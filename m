From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/public-inbox: use DynamicUser for readers
Date: Fri, 16 Jun 2023 21:21:34 +0000
Message-ID: <234641.rc1232790837@nixpkgs.nixlore.dev>
In-Reply-To: <234641.patch.e3e4975c4954@nixpkgs.nixlore.dev>
References: <234641@nixpkgs.nixlore.dev> <234641.patch.e3e4975c4954@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/234641#discussion_r1232790837
X-GitHub-Login: SuperSandro2000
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

Should this be uncommented or what was your idea?
