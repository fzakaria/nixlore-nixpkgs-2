From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/cryptpad: init, cryptpad: init at 2024.6.0
Date: Fri, 22 Dec 2023 08:20:02 +0000
Message-ID: <251687.rc1434829097@nixpkgs.nixlore.dev>
In-Reply-To: <251687.rc1434499679@nixpkgs.nixlore.dev>
References: <251687@nixpkgs.nixlore.dev> <251687.rc1434499679@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/251687#discussion_r1434829097
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/cryptpad.nix b/nixos/modules/services/web-apps/cryptpad.nix
> @@ -0,0 +1,213 @@
> [...]
> +      assertions = [
> +        { assertion = cfg.settings.httpUnsafeOrigin != "";
> +          message = "services.cryptpad.settings.httpUnsafeOrigin is required";
> +        }
> +        { assertion = strings.hasPrefix "https://" cfg.settings.httpUnsafeOrigin;
> +          message = "services.cryptpad.settings.httpUnsafeOrigin must start with https://";
> +        }
> +        { assertion = isNull cfg.settings.httpSafeOrigin || strings.hasPrefix "https://" cfg.settings.httpSafeOrigin;

Fixed
