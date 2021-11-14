From: "l0b0" <l0b0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/pam: avoid extra lines in pam files
Date: Sun, 14 Nov 2021 04:45:43 +0000
Message-ID: <145574.rc748797380@nixpkgs.nixlore.dev>
In-Reply-To: <145574.rc748781195@nixpkgs.nixlore.dev>
References: <145574@nixpkgs.nixlore.dev> <145574.rc748781195@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/145574#discussion_r748797380
X-GitHub-Login: l0b0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/security/pam.nix b/nixos/modules/security/pam.nix
> @@ -370,156 +370,262 @@ let
> [...]
> +          optionalString (config.services.sssd.enable && cfg.sssdStrictAccess==false)
> +            ''
> +              account sufficient ${pkgs.sssd}/lib/security/pam_sss.so
> +            '' +
> +          optionalString (config.services.sssd.enable && cfg.sssdStrictAccess)
> +            ''
> +              account [default=bad success=ok user_unknown=ignore] ${pkgs.sssd}/lib/security/pam_sss.so
> +            '' +

Thanks! I've applied this suggestion to the whole thing.
