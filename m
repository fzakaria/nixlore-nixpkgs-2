From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] nixos/jool: add service for setting up SIIT/NAT64
Date: Sun, 02 Jul 2023 00:46:23 +0000
Message-ID: <240982.rc1249046565@nixpkgs.nixlore.dev>
In-Reply-To: <240982.patch.1f28c8defc11@nixpkgs.nixlore.dev>
References: <240982@nixpkgs.nixlore.dev> <240982.patch.1f28c8defc11@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/240982#discussion_r1249046565
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/jool.nix b/nixos/modules/services/networking/jool.nix
> @@ -0,0 +1,222 @@
> [...]
> +      ${lib.optionalString cfg.nat64.enable "jool file check ${nat64Conf}"}
> +      printf 'ok\n'
> +      touch "$out"
> +    '');
> +
> +    networking.jool.nat64.config = mkDefaultAttrs defaultNat64;
> +    networking.jool.siit.config  = mkDefaultAttrs defaultSiit;
> +

```suggestion
    networking.jool= {
      nat64.config = mkDefaultAttrs defaultNat64;
      siit.config  = mkDefaultAttrs defaultSiit;
    };
```
