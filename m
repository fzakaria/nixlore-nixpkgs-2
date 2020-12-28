From: "elseym" <elseym@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Allow customizing config.gateway.json for Unifi
Date: Mon, 28 Dec 2020 12:08:15 +0000
Message-ID: <107296.rc549324923@nixpkgs.nixlore.dev>
In-Reply-To: <107296.patch.6f310e5e369f@nixpkgs.nixlore.dev>
References: <107296@nixpkgs.nixlore.dev> <107296.patch.6f310e5e369f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107296#discussion_r549324923
X-GitHub-Login: elseym
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/unifi.nix b/nixos/modules/services/networking/unifi.nix
> @@ -28,10 +28,36 @@ let
> [...]
> +  ) cfg.sites);
>  in
>  {
>  
>    options = {
> +    services.unifi.sites = mkOption {
> +      description = "Site configuration";
> +      default = {};

maybe provide a simple example (this one is from the linked ui.com document)
```suggestion
      default = {};
      example = { default = { system.conntrack.timeout.tcp.close = "20"; }; };
```
