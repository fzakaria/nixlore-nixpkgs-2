From: "RaitoBezarius" <RaitoBezarius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/cryptpad: init, cryptpad: init at 2024.6.0
Date: Fri, 01 Sep 2023 22:42:14 +0000
Message-ID: <251687.rc1313607533@nixpkgs.nixlore.dev>
In-Reply-To: <251687.rc1310595707@nixpkgs.nixlore.dev>
References: <251687@nixpkgs.nixlore.dev> <251687.rc1310595707@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/251687#discussion_r1313607533
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/cryptpad.nix b/nixos/modules/services/web-apps/cryptpad.nix
> @@ -0,0 +1,447 @@
> [...]
> +          mode = "chroot-only";
> +        };
> +      };
> +    })
> +    (mkIf cfg.nginx.enable {
> +      assertions = [
> +        { assertion = nginx.enable;
> +          message = "nginx must be enabled";

IMHO, the way we do it in other modules is to have a portal from `cfg.nginx` inside a virtual host fragment of configuration.

This way, you can do things like `services.cryptpad.nginx.locations."/".xyz`, etc. and act upon the configuration from there.

It makes a lot of sense because then you can extend the NixOS module with any web server as long as you have the internal domain knowledge.

Conclusion: It should not enable NGINX, it should not assert NGINX is enabled. As it is in other modules.
