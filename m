From: "lheckemann" <lheckemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/zram: add zramSwap.memoryMax option
Date: Wed, 25 Nov 2020 13:38:39 +0000
Message-ID: <102855.rc530379820@nixpkgs.nixlore.dev>
In-Reply-To: <102855.patch.ad62155cb65a@nixpkgs.nixlore.dev>
References: <102855@nixpkgs.nixlore.dev> <102855.patch.ad62155cb65a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/102855#discussion_r530379820
X-GitHub-Login: lheckemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/config/zram.nix b/nixos/modules/config/zram.nix
> @@ -146,7 +155,12 @@ in
>  
>                # Calculate memory to use for zram
>                mem=$(${pkgs.gawk}/bin/awk '/MemTotal: / {
> -                  print int($2*${toString cfg.memoryPercent}/100.0/${toString devicesCount}*1024)
> +                  value=int($2*${toString cfg.memoryPercent}/100.0/${toString devicesCount}*1024);
> +                    ${if cfg.memoryMax != null then ''

```
lib.optionalString (cfg.memoryMax != null) ''
 …
''
```
