From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tailscale-nginx-auth: init at 1.48.2
Date: Thu, 19 Oct 2023 13:05:17 +0000
Message-ID: <255023.rc1365498818@nixpkgs.nixlore.dev>
In-Reply-To: <255023.patch.1f915de20803@nixpkgs.nixlore.dev>
References: <255023@nixpkgs.nixlore.dev> <255023.patch.1f915de20803@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/255023#discussion_r1365498818
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-servers/nginx/tailscale-auth.nix b/nixos/modules/services/web-servers/nginx/tailscale-auth.nix
> @@ -0,0 +1,166 @@
> [...]
> +with lib;
> +
> +let
> +  cfg = config.services.nginx.tailscaleAuth;
> +in
> +{
> +  options.services.nginx.tailscaleAuth = {
> +    enable = mkEnableOption (lib.mdDoc "tailscale.nginx-auth");

No matter how we conclude about the executable name, I think this should refer to the service itself, not the executable

```suggestion
    enable = mkEnableOption (lib.mdDoc "tailscale-nginx-auth");
```
