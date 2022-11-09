From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/oauth2_proxy_nginx: re-do virtualHosts option
Date: Wed, 09 Nov 2022 19:22:35 +0000
Message-ID: <192446.rc1018329445@nixpkgs.nixlore.dev>
In-Reply-To: <192446.patch.16e778517993@nixpkgs.nixlore.dev>
References: <192446@nixpkgs.nixlore.dev> <192446.patch.16e778517993@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/192446#discussion_r1018329445
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/security/oauth2_proxy_nginx.nix b/nixos/modules/services/security/oauth2_proxy_nginx.nix
> @@ -4,6 +4,11 @@ let
>    cfg = config.services.oauth2_proxy.nginx;
>  in
>  {
> +  imports = [
> +    (mkRemovedOptionModule [ "services" "oauth2_proxy" "nginx" "virtualHosts" ]
> +      "This option has been removed in favor of 'services.oauth2_proxy.nginx.virtualHostLocations' which allows setting the proxy protection at a per-location level.")

Can't we map this onto the new option?
