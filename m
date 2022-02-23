From: "gador" <gador@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/pgadmin4: init
Date: Wed, 23 Feb 2022 15:41:56 +0000
Message-ID: <161521.rc813029895@nixpkgs.nixlore.dev>
In-Reply-To: <161521.r891271702@nixpkgs.nixlore.dev>
References: <161521@nixpkgs.nixlore.dev> <161521.r891271702@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/161521#discussion_r813029895
X-GitHub-Login: gador
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/admin/pgadmin4.nix b/nixos/modules/services/admin/pgadmin4.nix
> @@ -0,0 +1,106 @@
> [...]
> +    };
> +
> +    systemd.services.pgadmin4 = {
> +      wantedBy = [ "multi-user.target" ];
> +      after = [ "network.target" ];
> +      # requires = [ "network.target" "postgresql.service" ];
> +      requires = [ "network.target" ];
> +      wants = [ "postgresql.service" ]; # might not exist

I'd remove that
