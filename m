From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nginx: detect duplicate modules
Date: Wed, 14 Dec 2022 18:34:10 +0000
Message-ID: <206061.rc1048830672@nixpkgs.nixlore.dev>
In-Reply-To: <206061.patch.6c61c436cf8f@nixpkgs.nixlore.dev>
References: <206061@nixpkgs.nixlore.dev> <206061.patch.6c61c436cf8f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/206061#discussion_r1048830672
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/http/nginx/generic.nix b/pkgs/servers/http/nginx/generic.nix
> @@ -41,6 +44,8 @@ let
>  
>  in
>  
> +assert assertMsg (unique moduleNames == moduleNames) "nginx: duplicate modules: ${concatStringsSep ", " moduleNames}";

```suggestion
assert assertMsg (unique moduleNames == moduleNames) "nginx: duplicate modules: ${concatStringsSep ", " moduleNames}. A common cause for this problem is that services.nginx.additionalModules setting adds a module which the nixos module itself already adds";
```
