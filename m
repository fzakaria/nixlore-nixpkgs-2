From: "cpcloud" <cpcloud@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/prometheus: add gce_sd_configs scrapeConfig option
Date: Sun, 10 Jan 2021 17:05:17 +0000
Message-ID: <107895.rc554595081@nixpkgs.nixlore.dev>
In-Reply-To: <107895.rc554578846@nixpkgs.nixlore.dev>
References: <107895@nixpkgs.nixlore.dev> <107895.rc554578846@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107895#discussion_r554595081
X-GitHub-Login: cpcloud
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/monitoring/prometheus/default.nix b/nixos/modules/services/monitoring/prometheus/default.nix
> @@ -555,6 +563,48 @@ let
> [...]
> +
> +      port = mkDefOpt types.int "80" ''
> +        The port to scrape metrics from. If using the public IP address, this
> +        must instead be specified in the relabeling rule.
> +      '';
> +
> +      tag_separator = mkDefOpt types.str "," ''
> +        The tag separator is used to separate the tags on concatenation.

Cool, will add. FWIW I took all of the descriptions directly from the Prometheus docs.
