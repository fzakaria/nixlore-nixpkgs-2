From: "AmandaCameron" <AmandaCameron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/prometheus/pihole: Remove interval argument.
Date: Wed, 14 Dec 2022 18:55:38 +0000
Message-ID: <191539.rc1048850180@nixpkgs.nixlore.dev>
In-Reply-To: <191539.rc1048837478@nixpkgs.nixlore.dev>
References: <191539@nixpkgs.nixlore.dev> <191539.rc1048837478@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/191539#discussion_r1048850180
X-GitHub-Login: AmandaCameron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/monitoring/prometheus/exporters/pihole.nix b/nixos/modules/services/monitoring/prometheus/exporters/pihole.nix
> @@ -7,6 +7,13 @@ let
> [...]
>  {
>    port = 9617;
> +  imports = [
> +    # removed option 'services.prometheus.exporters.pihole.interval'
> +    (mkRemovedOptionModule [ "interval" ] ''
> +      As of prometheus-pihole-exporter 0.3.0 this option no-longer exists.
> +    '')
> +     ({ options.warnings = options.warnings; options.assertions = options.assertions; })

 If you mean the `({ options.wa ...` it's because otherwise the docs refuse to build. I suspect this is a deficet in the way the modules are done for the exporters, which I feel are out-of-scope to fix in this PR. I only learned it was necessary by  looking at other uses of mkRemovedOptionModule in the other prometheus exporters.
