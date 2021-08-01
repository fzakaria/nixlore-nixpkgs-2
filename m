From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/squid: statically validate config using 'squid -k parse'
Date: Sun, 01 Aug 2021 08:21:18 +0000
Message-ID: <132058.rc680473149@nixpkgs.nixlore.dev>
In-Reply-To: <132058.patch.92731c0044a0@nixpkgs.nixlore.dev>
References: <132058@nixpkgs.nixlore.dev> <132058.patch.92731c0044a0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/132058#discussion_r680473149
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/squid.nix b/nixos/modules/services/networking/squid.nix
> @@ -95,6 +95,10 @@ let
>      refresh_pattern .               0       20%     4320
>    '');
>  
> +  squidConfig = pkgs.runCommand "squid-validated.conf" {} ''
> +    ${pkgs.squid}/bin/squid -k parse -f "${squidConfigRaw}"

This will also fail when you use certificates:

```
squid-validated.conf> 2021/08/01 08:20:15| ERROR: unable to load certificate file '/var/lib/acme/thalheim.io/fullchain.pem': error:02001002:system library:fopen:No such file or directory
squid-validated.conf> 2021/08/01 08:20:15| WARNING: 'HTTPS_port [::]:8889' missing certificate in '/var/lib/acme/thalheim.io/fullchain.pem'
```
