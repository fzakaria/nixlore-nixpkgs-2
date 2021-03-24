From: "erictapen" <erictapen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/mastodon: enable hardening mode
Date: Wed, 24 Mar 2021 16:28:21 +0000
Message-ID: <113190.rc600652071@nixpkgs.nixlore.dev>
In-Reply-To: <113190.rc600515255@nixpkgs.nixlore.dev>
References: <113190@nixpkgs.nixlore.dev> <113190.rc600515255@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113190#discussion_r600652071
X-GitHub-Login: erictapen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/mastodon.nix b/nixos/modules/services/web-apps/mastodon.nix
> @@ -43,8 +43,32 @@ let
> [...]
>      UMask = "0027";
> +    # Capabilities
> +    CapabilityBoundingSet = "";
> +    # Security
> +    NoNewPrivileges = true;
>      # Sandboxing
> +    ProtectSystem = "strict";
> +    ProtectHome = true;

I see :+1:
