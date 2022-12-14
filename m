From: "Izorkin" <Izorkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/nginx: add recommended brotli settings
Date: Wed, 14 Dec 2022 17:36:58 +0000
Message-ID: <188002.rc1048769396@nixpkgs.nixlore.dev>
In-Reply-To: <188002.rc1047829916@nixpkgs.nixlore.dev>
References: <188002@nixpkgs.nixlore.dev> <188002.rc1047829916@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/188002#discussion_r1048769396
X-GitHub-Login: Izorkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/http/nginx/modules.nix b/pkgs/servers/http/nginx/modules.nix
> @@ -67,15 +67,14 @@ in
> [...]
>      }; in
> -      pkgs.runCommand "ngx_brotli-src" { } ''
> -        cp -a ${gitsrc} $out
> +      pkgs.runCommand "brotli" { } ''
> +        cp -a ${src'} $out
>          substituteInPlace $out/filter/config \
>            --replace '$ngx_addon_dir/deps/brotli/c' ${lib.getDev pkgs.brotli}
>        '';

this variant not workin:
```
...
      rev = "6e975bcb015f62e1f303054897783355e2a877dc";
      sha256 = "sha256-nBstePpxUp58ebDpSlCWmhkCtiRlJsSDnagLkzxMZhE=";
      postFetch = ''
        substituteInPlace $out/filter/config \
          --replace '$ngx_addon_dir/deps/brotli/c' ${lib.getDev pkgs.brotli}
      '';
    };
    inputs = [ pkgs.brotli ];
  };
```
Build log:
```
nginx> checking for getaddrinfo() ... found
nginx> configuring additional modules
nginx> adding module in /nix/store/2ysp5ichpccf4lv1wp2qcwz0bmm840f1-rtmp
nginx>  + ngx_rtmp_module was configured
nginx> adding module in /nix/store/6pb7j6kymf3y4xs5blp3g8mwin2j22kk-dav
nginx>  + ngx_http_dav_ext_module was configured
nginx> adding module in /nix/store/zx05c5lb0ivmjx6fmaa5csjrqpc7fwjc-moreheaders
nginx>  + ngx_http_headers_more_filter_module was configured
nginx> adding module in /nix/store/7d28d91dmzwpf4ahm0wjjy88ajqrwc8c-brotli
nginx> ./configure: error: no /nix/store/7d28d91dmzwpf4ahm0wjjy88ajqrwc8c-brotli/config was found
error: builder for '/nix/store/0aia49f14xb35gqzz9imb7hmviyc2dyr-nginx-1.22.1.drv' failed with exit code 1;

```
