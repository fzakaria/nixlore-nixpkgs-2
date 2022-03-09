From: "scvalex" <scvalex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nbd: add nbd service and test
Date: Wed, 09 Mar 2022 11:42:54 +0000
Message-ID: <163009.rc822562526@nixpkgs.nixlore.dev>
In-Reply-To: <163009.rc822050540@nixpkgs.nixlore.dev>
References: <163009@nixpkgs.nixlore.dev> <163009.rc822050540@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/163009#discussion_r822562526
X-GitHub-Login: scvalex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/nbd.nix b/nixos/modules/services/networking/nbd.nix
> @@ -0,0 +1,152 @@
> [...]
> +        RestrictAddressFamilies = "AF_INET AF_INET6";
> +        RestrictNamespaces = true;
> +        RestrictRealtime = true;
> +        RestrictSUIDSGID = true;
> +        UMask = "0077";
> +      };
> +      unitConfig = {
> +        StartLimitIntervalSec = 0;

Ugh.  I think I disagree with that on a philosophical level: services should always try to restart and failure detection should be done by something external.  I'll remove that in the PR and I can add it in my own configuration.
