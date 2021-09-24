From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Lemmy module with database
Date: Fri, 24 Sep 2021 23:40:29 +0000
Message-ID: <139174.rc715953210@nixpkgs.nixlore.dev>
In-Reply-To: <139174.patch.39757fe7cc23@nixpkgs.nixlore.dev>
References: <139174@nixpkgs.nixlore.dev> <139174.patch.39757fe7cc23@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/139174#discussion_r715953210
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/lemmy.nix b/nixos/modules/services/web-apps/lemmy.nix
> @@ -0,0 +1,142 @@
> [...]
> +          description = ''the domain name of your instance (eg "lemmy.ml")'';
> +        };
> +        options.port = mkOption {
> +          type = types.port;
> +          default = 8536;
> +          description = "port where lemmy should listen for incoming requests";
> +        };
> +        # TODO: this is a secret, should not be in nix-store

I agree. We have a few ways to take care of this, like generating the actual configuration file with secrets during the service startup. From the rest of your code it looks like you likely understand that, but if you don't please don't hesitate to ask for clarification and/or help.

Let's just make sure we don't add any secrets to the nix store.
