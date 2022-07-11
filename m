From: "aidalgol" <aidalgol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pass-secret-service: unstable-2020-04-12 -> unstable-2022-03-21
Date: Mon, 11 Jul 2022 19:32:01 +0000
Message-ID: <168879.rc918282148@nixpkgs.nixlore.dev>
In-Reply-To: <168879.rc917962834@nixpkgs.nixlore.dev>
References: <168879@nixpkgs.nixlore.dev> <168879.rc917962834@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/168879#discussion_r918282148
X-GitHub-Login: aidalgol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/pass-secret-service.nix b/nixos/tests/pass-secret-service.nix
> @@ -0,0 +1,74 @@
> [...]
> +      imports = [ ./common/user-account.nix ];
> +
> +      systemd.packages = [
> +        pkgs.pass-secret-service
> +      ];
> +      services.dbus.packages = [
> +        pkgs.pass-secret-service
> +      ];

Done.  Now the user can simply use,
```nix
services.passSecretService.enable = true;
```
