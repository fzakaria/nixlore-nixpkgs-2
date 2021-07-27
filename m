From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/node-red: add module
Date: Tue, 27 Jul 2021 02:59:00 +0000
Message-ID: <116578.rc677081062@nixpkgs.nixlore.dev>
In-Reply-To: <116578.patch.badbbb7e056e@nixpkgs.nixlore.dev>
References: <116578@nixpkgs.nixlore.dev> <116578.patch.badbbb7e056e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/116578#discussion_r677081062
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/node-red.nix b/nixos/modules/services/web-apps/node-red.nix
> @@ -0,0 +1,112 @@
> [...]
> +    };
> +
> +    user = mkOption {
> +      type = types.str;
> +      default = defaultUser;
> +      description = ''
> +        Node-RED will be run under this user (user will be created if it doesn't exist.
> +        This can be your user name).

This description isn't accurate. The user will not be created *unless* the default is specified. This is a common pattern in NixOS modules, but your `description` does not reflect this.
