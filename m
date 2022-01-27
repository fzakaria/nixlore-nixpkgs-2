From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Add headscale module
Date: Thu, 27 Jan 2022 23:28:50 +0000
Message-ID: <157046.rc794085220@nixpkgs.nixlore.dev>
In-Reply-To: <157046.rc794052805@nixpkgs.nixlore.dev>
References: <157046@nixpkgs.nixlore.dev> <157046.rc794052805@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/157046#discussion_r794085220
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/headscale.nix b/nixos/modules/services/networking/headscale.nix
> @@ -0,0 +1,486 @@
> [...]
> +    users.groups = optionalAttrs (cfg.group == "headscale") {
> +      headscale = { };
> +    };
> +
> +    users.users = optionalAttrs (cfg.user == "headscale") {
> +      headscale = {
> +        description = "headscale user";
> +        createHome = true;

Agreed. `createHome` is a "bad" way to provision directories.
