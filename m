From: "anoadragon453" <anoadragon453@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [Backport release-22.05] libuiohook: init at 1.2.2
Date: Mon, 18 Jul 2022 20:32:16 +0000
Message-ID: <182007.rc923831430@nixpkgs.nixlore.dev>
In-Reply-To: <182007.patch.6467db1205d7@nixpkgs.nixlore.dev>
References: <182007@nixpkgs.nixlore.dev> <182007.patch.6467db1205d7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/182007#discussion_r923831430
X-GitHub-Login: anoadragon453
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/libuiohook.nix b/nixos/tests/libuiohook.nix
> @@ -0,0 +1,21 @@
> [...]
> +      let user = nodes.client.config.users.users.alice;
> +      in {
> +        imports = [ ./common/user-account.nix ./common/x11.nix ];
> +
> +        environment.systemPackages = [ pkgs.libuiohook.test ];
> +
> +        test-support.displayManager.auto.user = user.name;
> +      };

I realise now that the indentation is off here, though I assume this is best fixed in a separate PR to both branches(?).
