From: "ckiee" <ckiee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/keter: init at 2.0.1
Date: Wed, 08 Jun 2022 20:23:14 +0000
Message-ID: <162484.rc892828575@nixpkgs.nixlore.dev>
In-Reply-To: <162484.patch.a4d72ad6289a@nixpkgs.nixlore.dev>
References: <162484@nixpkgs.nixlore.dev> <162484.patch.a4d72ad6289a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/162484#discussion_r892828575
X-GitHub-Login: ckiee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-servers/keter/default.nix b/nixos/modules/services/web-servers/keter/default.nix
> @@ -0,0 +1,166 @@
> [...]
> +        ip-from-header = true;
> +        listeners = [{
> +          host = "*4";
> +          port = 81;
> +        }];
> +      };
> +      # root is required to function in nixos .
> +      # port 81 is set to default to allow nginx to reverse proxy into keter,

Can this port be exposed as an option with a default that is less likely to have a collision. And maybe one that's `>1024` so you don't need root/`CAP_NET_BIND_SERVICE`?
