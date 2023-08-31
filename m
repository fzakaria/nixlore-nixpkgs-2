From: "martinetd" <martinetd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/cryptpad: init, cryptpad: init at 2024.6.0
Date: Thu, 31 Aug 2023 11:29:03 +0000
Message-ID: <251687.rc1311490891@nixpkgs.nixlore.dev>
In-Reply-To: <251687.rc1310588928@nixpkgs.nixlore.dev>
References: <251687@nixpkgs.nixlore.dev> <251687.rc1310588928@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/251687#discussion_r1311490891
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

huh it ended up in a weird place somehow, sorry.

I'd rather keep it or something similar somewhere: right now if someone changes the paths in services.cryptpad.config.blockPath for example the nginx config we have here won't be correct -- we'd need to include a default value in our generated file and use it in the generated nginx config to have something robust.

I don't think it's really useful to do, so I didn't, but it's something to keep in mind if it comes up.
I'll move this comment to the config freeform when this discussion is closed
