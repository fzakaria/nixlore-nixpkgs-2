From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/oauth2_proxy_nginx: re-do virtualHosts option
Date: Fri, 23 Sep 2022 19:25:33 +0000
Message-ID: <192446.rc979003581@nixpkgs.nixlore.dev>
In-Reply-To: <192446.patch.16e778517993@nixpkgs.nixlore.dev>
References: <192446@nixpkgs.nixlore.dev> <192446.patch.16e778517993@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/192446#discussion_r979003581
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/security/oauth2_proxy_nginx.nix b/nixos/modules/services/security/oauth2_proxy_nginx.nix
> @@ -13,54 +17,66 @@ in
> [...]
> -        '';
> -      };
> -      locations."/".extraConfig = ''
> -        auth_request /oauth2/auth;
> -        error_page 401 = /oauth2/sign_in;
> +  config = {
> +    assertions = [{
> +      assertion = !builtins.any (loc: builtins.elem loc (flatten (builtins.attrValues cfg.virtualHostLocations))) [ "/oauth2/" "/oauth2/auth" ];

```suggestion
      assertion = !lib.any (loc: lib.elem loc (flatten (lib.attrValues cfg.virtualHostLocations))) [ "/oauth2/" "/oauth2/auth" ];
```
if there is a lib counterpart of a lib function that one should be used.
