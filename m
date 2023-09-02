From: "martinetd" <martinetd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/cryptpad: init, cryptpad: init at 2024.6.0
Date: Sat, 02 Sep 2023 00:56:20 +0000
Message-ID: <251687.rc1313671780@nixpkgs.nixlore.dev>
In-Reply-To: <251687.rc1310595707@nixpkgs.nixlore.dev>
References: <251687@nixpkgs.nixlore.dev> <251687.rc1310595707@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/251687#discussion_r1313671780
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

Do you have a typical module that does this?
I did a quick look around before writing this and there really is a bit of everything, I didn't see any common pattern. If you're aware of one, pointing me to a "typical" (or ideal) module would be great!
