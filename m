From: "Luflosi" <Luflosi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Add U-Boot firmware environment tool package and tool configuration module
Date: Fri, 07 Nov 2025 18:49:36 +0000
Message-ID: <245511.rc2504997592@nixpkgs.nixlore.dev>
In-Reply-To: <245511.patch.aa1397f99374@nixpkgs.nixlore.dev>
References: <245511@nixpkgs.nixlore.dev> <245511.patch.aa1397f99374@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/245511#discussion_r2504997592
X-GitHub-Login: Luflosi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/uboot-fwenv.nix b/nixos/modules/programs/uboot-fwenv.nix
> @@ -0,0 +1,65 @@
> [...]
> +      + optionalString (cfg.secsize != null) (
> +        " ${cfg.secsize}" + (optionalString (cfg.numsec != null) " ${cfg.numsec}")
> +      );
> +
> +    environment.systemPackages = [ cfg.package ];
> +  };
> +
> +  meta.maintainers = [ maintainers.cynerd ];

```suggestion
  meta.maintainers = with maintainers; [
    cynerd
    Luflosi
  ];
```
