From: "winterqt" <winterqt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [Backport release-22.05] libuiohook: init at 1.2.2
Date: Wed, 20 Jul 2022 16:08:07 +0000
Message-ID: <182007.rc925801208@nixpkgs.nixlore.dev>
In-Reply-To: <182007.rc923831430@nixpkgs.nixlore.dev>
References: <182007@nixpkgs.nixlore.dev> <182007.rc923831430@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/182007#discussion_r925801208
X-GitHub-Login: winterqt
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

Yeah, that's better fixed in a separate PR. (I don't see any off indentation though, everything looks properly aligned to 2 spaces. Can you point me to what you mean?)

To be honest, I wouldn't make a separate PR for this, since it seems like a very small, non-functionallity-related change; I'd just add it to your next PR relating to the package (like a bump). If you'd like to make a PR for this now though, feel free to request my review on it and I'll merge it ASAP.
