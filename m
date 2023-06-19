From: "pennae" <pennae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] {guacamole-server,guacamole-client}: init at 1.5.2
Date: Mon, 19 Jun 2023 11:33:49 +0000
Message-ID: <237824.rc1233930671@nixpkgs.nixlore.dev>
In-Reply-To: <237824.patch.6cc1b175d367@nixpkgs.nixlore.dev>
References: <237824@nixpkgs.nixlore.dev> <237824.patch.6cc1b175d367@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/237824#discussion_r1233930671
X-GitHub-Login: pennae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/guacamole-server.nix b/nixos/modules/services/web-apps/guacamole-server.nix
> @@ -0,0 +1,131 @@
> [...]
> +
> +          ::: {.note}
> +          If left as the default value this group will automatically be created
> +          on system activation, otherwise you are responsible for
> +          ensuring the group exists before the Guacamole service starts.
> +          :::
> +        '';
> +      };

if at all possible we should use `DynamicUser` on the service instead. it implies more hardenings and does not need to allocate static user ids that might be needed for other things.
