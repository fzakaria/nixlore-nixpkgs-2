From: "ncfavier" <ncfavier@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/nginx: add recommended brotli settings
Date: Tue, 13 Dec 2022 22:52:34 +0000
Message-ID: <188002.rc1047831416@nixpkgs.nixlore.dev>
In-Reply-To: <188002.patch.4a7d0140a081@nixpkgs.nixlore.dev>
References: <188002@nixpkgs.nixlore.dev> <188002.patch.4a7d0140a081@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/188002#discussion_r1047831416
X-GitHub-Login: ncfavier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-servers/nginx/default.nix b/nixos/modules/services/web-servers/nginx/default.nix
> @@ -422,6 +469,15 @@ in
> [...]
>        };
>  
> +      recommendedBrotliSettings = mkOption {
> +        default = false;
> +        type = types.bool;
> +        description = lib.mdDoc ''
> +          Enable recommended brotli settings. Required add the brotli module to
> +          services.nginx.additionalModules.

```suggestion
          Enable recommended brotli settings. Learn more about compression in Brotli format [here](https://github.com/google/ngx_brotli/blob/master/README.md).
          
          Requires adding the brotli module to `services.nginx.additionalModules`:
          
          ```nix
          services.nginx = {
            additionalModules = [ pkgs.nginxModules.brotli ];
            recommendedBrotliSettings = true;
          };
          ```
```
