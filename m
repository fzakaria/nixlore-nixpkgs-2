From: "erictapen" <erictapen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/mastodon: enable hardening mode
Date: Wed, 24 Mar 2021 14:13:09 +0000
Message-ID: <113190.rc600515255@nixpkgs.nixlore.dev>
In-Reply-To: <113190.patch.df20dd8d10ca@nixpkgs.nixlore.dev>
References: <113190@nixpkgs.nixlore.dev> <113190.patch.df20dd8d10ca@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113190#discussion_r600515255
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

Just one question: You didn't include `ProtectHome` in your PR to Mastodon. Could you elaborate why?
