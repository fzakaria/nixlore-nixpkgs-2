From: "Izorkin" <Izorkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/nginx: update description in compression modules
Date: Mon, 27 Mar 2023 11:43:05 +0000
Message-ID: <223091.rc1149188625@nixpkgs.nixlore.dev>
In-Reply-To: <223091.rc1149180108@nixpkgs.nixlore.dev>
References: <223091@nixpkgs.nixlore.dev> <223091.rc1149180108@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/223091#discussion_r1149188625
X-GitHub-Login: Izorkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-servers/nginx/default.nix b/nixos/modules/services/web-servers/nginx/default.nix
> @@ -185,7 +185,6 @@ let
>        ''}
>  
>        ${optionalString cfg.recommendedGzipSettings ''
> -        # https://docs.nginx.com/nginx/admin-guide/web-server/compression/

If activate Brotli compression, then this comment looks redundant:
```
  ssl_ciphers ...;
  brotli on;
  brotli_static on;
  brotli_comp_level 5;
  brotli_window 512k;
  brotli_min_length 256;
  brotli_types application/atom+xml ...;
  # https://docs.nginx.com/nginx/admin-guide/web-server/compression/
  gzip on;
  gzip_static on;
  gzip_vary on;
  gzip_comp_level 5;
  gzip_min_length 256;
  gzip_proxied expired no-cache no-store private auth;
  gzip_types ...;
```
