From: "hmenke" <hmenke@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/nginx: add cgit sub-service (v2)
Date: Thu, 21 Jan 2021 20:48:53 +0000
Message-ID: <110270.rc562187573@nixpkgs.nixlore.dev>
In-Reply-To: <110270.patch.345145db4121@nixpkgs.nixlore.dev>
References: <110270@nixpkgs.nixlore.dev> <110270.patch.345145db4121@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/110270#discussion_r562187573
X-GitHub-Login: hmenke
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-servers/nginx/cgit.nix b/nixos/modules/services/web-servers/nginx/cgit.nix
> @@ -0,0 +1,132 @@
> [...]
> +  };
> +in
> +{
> +  options.services.nginx.virtualHosts = mkOption {
> +    type = types.attrsOf (types.submodule ({ config, ... }:
> +      let
> +        cfg = config.cgit;
> +        pathLocationFix = if (cfg.location == "/") then  "" else cfg.location;

That is way too non-local.  Move this closer to the point of use. Or just remove it altogether as suggested below.
