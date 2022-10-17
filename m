From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/printing: add services.printing.stateless option
Date: Mon, 17 Oct 2022 21:54:27 +0000
Message-ID: <196477.rc997541743@nixpkgs.nixlore.dev>
In-Reply-To: <196477.patch.a99ab1fbc16d@nixpkgs.nixlore.dev>
References: <196477@nixpkgs.nixlore.dev> <196477.patch.a99ab1fbc16d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/196477#discussion_r997541743
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/printing/cupsd.nix b/nixos/modules/services/printing/cupsd.nix
> @@ -345,6 +354,11 @@ in
>  
>          preStart =
>            ''
> +            ${lib.optionalString cfg.stateless ''
> +              rm -rf /var/cache/cups
> +              rm -rf /var/spool/cups
> +              rm -rf /var/lib/cups
> +            ''}

```suggestion
        preStart = lib.optionalString cfg.stateless ''
          rm -rf /var/cache/cups /var/lib/cups /var/spool/cups
        '' + ''
```
