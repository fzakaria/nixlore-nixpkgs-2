From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fix: `pihole-exporter` NixOS module
Date: Mon, 06 Feb 2023 09:13:12 +0000
Message-ID: <214809.rc1097116102@nixpkgs.nixlore.dev>
In-Reply-To: <214809.rc1097091602@nixpkgs.nixlore.dev>
References: <214809@nixpkgs.nixlore.dev> <214809.rc1097091602@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/214809#discussion_r1097116102
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/monitoring/prometheus/exporters/pihole.nix b/nixos/modules/services/monitoring/prometheus/exporters/pihole.nix
> @@ -6,68 +6,72 @@ let
>    cfg = config.services.prometheus.exporters.pihole;
>  in
>  {
> +  imports = [
> +    (mkRemovedOptionModule [ "interval"] "This option has been removed.")
> +     ({ options.warnings = options.warnings; options.assertions = options.assertions; })

The way below is correct, I believe. And there's no need to do that options.warnings thing.
```
mkRemovedOptionModule [ "prometheus" "exporters" "pihole" "interval" ] "This option has been removed."
```
