From: "anoadragon453" <anoadragon453@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [Backport release-22.05] libuiohook: init at 1.2.2
Date: Wed, 20 Jul 2022 22:00:05 +0000
Message-ID: <182007.rc926088755@nixpkgs.nixlore.dev>
In-Reply-To: <182007.rc923831430@nixpkgs.nixlore.dev>
References: <182007@nixpkgs.nixlore.dev> <182007.rc923831430@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/182007#discussion_r926088755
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

Ah, it's incredibly minor. Just that lines 6-13 are indented by 4 spaces when they would ideally be 2.

Cleaning it up in the next package bump sounds good to me!
