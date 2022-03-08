From: "pennae" <pennae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nbd: add nbd service and test
Date: Tue, 08 Mar 2022 20:37:25 +0000
Message-ID: <163009.rc822050540@nixpkgs.nixlore.dev>
In-Reply-To: <163009.patch.252f20aaa274@nixpkgs.nixlore.dev>
References: <163009@nixpkgs.nixlore.dev> <163009.patch.252f20aaa274@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/163009#discussion_r822050540
X-GitHub-Login: pennae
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

this probably isn't a good idea. we should give up restarting a service at *some* point and report an error, otherwise incorrect configuration can lead to broken systems that don't readily report their failures.
