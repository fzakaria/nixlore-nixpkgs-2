From: "martinetd" <martinetd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/cryptpad: init, cryptpad: init at 2024.6.0
Date: Fri, 01 Sep 2023 10:44:07 +0000
Message-ID: <251687.rc1312873032@nixpkgs.nixlore.dev>
In-Reply-To: <251687.rc1310588928@nixpkgs.nixlore.dev>
References: <251687@nixpkgs.nixlore.dev> <251687.rc1310588928@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/251687#discussion_r1312873032
X-GitHub-Login: martinetd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/cryptpad.nix b/nixos/modules/services/web-apps/cryptpad.nix
> @@ -0,0 +1,447 @@
> [...]
> +        type = types.bool;
> +        default = true;
> +        description = mdDoc ''
> +          Manage cryptpad's nginx configuration.
> +          The virtual hosts are taken from config.services.cryptpad.config's httpUnsafeOrigin and httpSafeOrigin
> +        '';
> +      };
> +      # TODO: allow configure things like api/file domains?

Right, so, "blockPath" is a setting in the `config/config.example.js` of the cryptpad repo: one can change this through the `services.cryptpad.config` freeform if they want to... But it wouldn't work, because we hardcoded `/var/lib/cryptpad/block` in the nginx config.
(It's not in the default values because it's not really needed -- we use the implicit defaults in cryptpad itself for the nodejs service)

Point being, I don't think it's obvious that the nginx config we use depends on the default values, so we probably ought to keep it as a comment somewhere, until someone comes along and parametrizes the config (in case of blockPath it's just a single word to change in the config, so it's not that difficult per se, but there's a dozen fooPath variables in the cryptpad config so doing everything would be a bit of work for little value in my opinion)

I'll move the comment to the end of the freeform and reword it a bit to make it more clear
