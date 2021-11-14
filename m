From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/pam: avoid extra lines in pam files
Date: Sun, 14 Nov 2021 00:32:45 +0000
Message-ID: <145574.rc748781195@nixpkgs.nixlore.dev>
In-Reply-To: <145574.patch.ef58bbf9b7ce@nixpkgs.nixlore.dev>
References: <145574@nixpkgs.nixlore.dev> <145574.patch.ef58bbf9b7ce@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/145574#discussion_r748781195
X-GitHub-Login: Artturin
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

```suggestion
          optionalString (config.services.sssd.enable && cfg.sssdStrictAccess==false) ''
            account sufficient ${pkgs.sssd}/lib/security/pam_sss.so
          '' +
          optionalString (config.services.sssd.enable && cfg.sssdStrictAccess) ''
            account [default=bad success=ok user_unknown=ignore] ${pkgs.sssd}/lib/security/pam_sss.so
          '' +
```

like this it matches whats down below and is a bit more compact but still not too crowded
