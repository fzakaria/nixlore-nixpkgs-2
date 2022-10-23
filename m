From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rpki-client: init at 8.0
Date: Sun, 23 Oct 2022 23:26:57 +0000
Message-ID: <197445.rc1002789662@nixpkgs.nixlore.dev>
In-Reply-To: <197445.patch.03e9f77a167a@nixpkgs.nixlore.dev>
References: <197445@nixpkgs.nixlore.dev> <197445.patch.03e9f77a167a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/197445#discussion_r1002789662
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/rpki-client.nix b/nixos/modules/services/networking/rpki-client.nix
> @@ -0,0 +1,108 @@
> [...]
> +with lib;
> +
> +let
> +  cfg = config.services.rpki-client;
> +  tals = [
> +    "${cfg.package}/etc/rpki/afrinic.tal" "${cfg.package}/etc/rpki/apnic.tal"
> +    "${cfg.package}/etc/rpki/lacnic.tal" "${cfg.package}/etc/rpki/ripe.tal" ]
> +    ++ optional cfg.accept-arin-rpa "${pkgs.rpki-arin-tal}/arin.tal"

```suggestion
    ++ optional cfg.accept-arin-rpa "${cfg.package}/arin.tal"
```
