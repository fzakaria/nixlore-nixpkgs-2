From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/oauth2_proxy_nginx: re-do virtualHosts option
Date: Fri, 23 Sep 2022 19:26:09 +0000
Message-ID: <192446.rc979003967@nixpkgs.nixlore.dev>
In-Reply-To: <192446.patch.16e778517993@nixpkgs.nixlore.dev>
References: <192446@nixpkgs.nixlore.dev> <192446.patch.16e778517993@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/192446#discussion_r979003967
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/security/oauth2_proxy_nginx.nix b/nixos/modules/services/security/oauth2_proxy_nginx.nix
> @@ -13,54 +17,66 @@ in
> [...]
> -        # requires running with --set-xauthrequest flag
> -        auth_request_set $user   $upstream_http_x_auth_request_user;
> -        auth_request_set $email  $upstream_http_x_auth_request_email;
> -        proxy_set_header X-User  $user;
> -        proxy_set_header X-Email $email;
> +    services.nginx = mkIf (cfg.virtualHostLocations != { }) {
> +      recommendedProxySettings = true; # needed because duplicate headers
> +      virtualHosts = builtins.mapAttrs

```suggestion
      virtualHosts = lib.mapAttrs
```
