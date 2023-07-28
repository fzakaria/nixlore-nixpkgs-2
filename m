From: "RaitoBezarius" <RaitoBezarius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/nginx: move status page config to `services.nginx`
Date: Fri, 28 Jul 2023 18:09:47 +0000
Message-ID: <245893.rc1277930404@nixpkgs.nixlore.dev>
In-Reply-To: <245893.patch.d803f78e7c97@nixpkgs.nixlore.dev>
References: <245893@nixpkgs.nixlore.dev> <245893.patch.d803f78e7c97@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/245893#discussion_r1277930404
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-servers/nginx/default.nix b/nixos/modules/services/web-servers/nginx/default.nix
> @@ -1175,6 +1158,21 @@ in
>      services.nginx.additionalModules = optional cfg.recommendedBrotliSettings pkgs.nginxModules.brotli
>        ++ lib.optional cfg.recommendedZstdSettings pkgs.nginxModules.zstd;
>  
> +    services.nginx.virtualHosts.localhost = mkIf cfg.statusPage {
> +      listenAddresses = [

```suggestion
      listenAddresses = lib.mkDefault [
```

probably?
