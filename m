From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] preload: init at 0.6.4
Date: Mon, 30 Oct 2023 13:38:30 +0000
Message-ID: <260902.rc1376240034@nixpkgs.nixlore.dev>
In-Reply-To: <260902.patch.a0f5d5e500b4@nixpkgs.nixlore.dev>
References: <260902@nixpkgs.nixlore.dev> <260902.patch.a0f5d5e500b4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/260902#discussion_r1376240034
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/preload.nix b/nixos/modules/services/misc/preload.nix
> @@ -0,0 +1,32 @@
> [...]
> +  cfg = config.services.preload;
> +  preload = pkgs.${pkgs.system}.preload;
> +in {
> +  meta = { maintainers = preload.meta.maintainers; };
> +
> +  options = {
> +    services.preload = { enable = mkEnableOption (mdDoc "preload"); };
> +  };

This is a bit of a nit, but this option declaration looks a bit weird. I'd imagine there won't be any non-`services.preload` option anytime soon, but there might be more options inside `service.preload` which would make a somewhat unclean diff once you unroll the oneliner.

How about this?

```suggestion
  options.services.preload = {
    enable = mkEnableOption (mdDoc "preload");
  };
```
