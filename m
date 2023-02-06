From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fix: `pihole-exporter` NixOS module
Date: Mon, 06 Feb 2023 09:24:36 +0000
Message-ID: <214809.rc1097127934@nixpkgs.nixlore.dev>
In-Reply-To: <214809.rc1097091602@nixpkgs.nixlore.dev>
References: <214809@nixpkgs.nixlore.dev> <214809.rc1097091602@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/214809#discussion_r1097127934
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

Asked about this on matrix. Yes you were correct, this is something specific to the prometheus modules... Sorry for the noise.
