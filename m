From: "martinetd" <martinetd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/cryptpad: init, cryptpad: init at 2024.6.0
Date: Thu, 31 Aug 2023 11:25:13 +0000
Message-ID: <251687.rc1311486800@nixpkgs.nixlore.dev>
In-Reply-To: <251687.rc1310595707@nixpkgs.nixlore.dev>
References: <251687@nixpkgs.nixlore.dev> <251687.rc1310595707@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/251687#discussion_r1311486800
X-GitHub-Login: martinetd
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

In my nixos config I also have a few other settings like `recommendedTlsSettings` and others; I'm not sure how much we'd want to include in the cryptpad module or not? e.g. is nginx safe without these recommended settings? (and if not why do these default to false!)

Looking for `nginx.enable` in nixos/modules we have both kinds of services -- sourcehut for example has an assert like this, and nextcloud has `services.nginx.enable = mkDefault true`; some have a straight `= true` without mkDefault, some use it without checking...  Some also set their own 'nginx' option to config.services.nginx.enable.

My personal preference is that one 'config.services.foo' shouldn't enable not obviously related services automatically, so either this assert or defaulting services.cryptpad.nginx to services.nginx.enable, but I don't have any strong feeling either way so happy to set this here instead as you suggest. (read: will do if you confirm)
