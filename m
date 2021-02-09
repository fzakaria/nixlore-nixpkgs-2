From: "kloenk" <kloenk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] prometheus flow exporter
Date: Tue, 09 Feb 2021 13:27:15 +0000
Message-ID: <112442.rc572881801@nixpkgs.nixlore.dev>
In-Reply-To: <112442.rc572863838@nixpkgs.nixlore.dev>
References: <112442@nixpkgs.nixlore.dev> <112442.rc572863838@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/112442#discussion_r572881801
X-GitHub-Login: kloenk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/monitoring/prometheus/exporters/flow-exporter.nix b/nixos/modules/services/monitoring/prometheus/exporters/flow-exporter.nix
> @@ -0,0 +1,50 @@
> [...]
> +let
> +  cfg = config.services.prometheus.exporters.flow-exporter;
> +in {
> +  port = 9590;
> +  extraOpts = {
> +    brokers = mkOption {
> +      type = types.listOf types.str;
> +      example = ''[ "kafka.example.org:19092" ]'';

Still changed to literalExample, not sure why node-exporter does it another way
