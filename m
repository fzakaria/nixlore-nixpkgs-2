From: "RaitoBezarius" <RaitoBezarius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/nginx: validate config at build time
Date: Thu, 22 Dec 2022 21:37:48 +0000
Message-ID: <205561.c1363373705@nixpkgs.nixlore.dev>
In-Reply-To: <205561@nixpkgs.nixlore.dev>
References: <205561@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/205561#issuecomment-1363373705
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Could you share more of the config? I'm trying to reproduce with the nginx nixos test:
> 
> ```diff
> diff --git a/nixos/tests/nginx.nix b/nixos/tests/nginx.nix
> index d9d073822a1..1b06759c162 100644
> --- a/nixos/tests/nginx.nix
> +++ b/nixos/tests/nginx.nix
> @@ -13,6 +13,7 @@ import ./make-test-python.nix ({ pkgs, ... }: {
>    nodes = {
>      webserver = { pkgs, lib, ... }: {
>        services.nginx.enable = true;
> +      services.nginx.upstreams.yay.servers."1.2.3.4:3000" = {};
>        services.nginx.commonHttpConfig = ''
>          log_format ceeformat '@cee: {"status":"$status",'
>            '"request_time":$request_time,'
> @@ -57,6 +58,7 @@ import ./make-test-python.nix ({ pkgs, ... }: {
>  
>        specialisation.reloadRestartSystem.configuration = {
>          services.nginx.package = pkgs.nginxMainline;
> +        services.nginx.virtualHosts."yay.com".locations."/".proxyPass = "https://1.2.3.4:443";
>        };
>  
>        specialisation.reloadWithErrorsSystem.configuration = {
> ```
> 
> but it still builds.

You need DNS in your `proxyPass`, try something like `https://example.com:443` and maybe some DNSMasq pointing `example.com` to `1.2.3.4`.
