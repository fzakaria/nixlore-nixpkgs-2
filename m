From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/prometheus/pihole: Remove interval argument.
Date: Wed, 14 Dec 2022 18:43:03 +0000
Message-ID: <191539.rc1048838479@nixpkgs.nixlore.dev>
In-Reply-To: <191539.patch.4c1ba669282c@nixpkgs.nixlore.dev>
References: <191539@nixpkgs.nixlore.dev> <191539.patch.4c1ba669282c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/191539#discussion_r1048838479
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/monitoring/prometheus/exporters/pihole.nix b/nixos/modules/services/monitoring/prometheus/exporters/pihole.nix
> @@ -7,6 +7,13 @@ let
>  in
>  {
>    port = 9617;
> +  imports = [
> +    # removed option 'services.prometheus.exporters.pihole.interval'
> +    (mkRemovedOptionModule [ "interval" ] ''
> +      As of prometheus-pihole-exporter 0.3.0 this option no-longer exists.
> +    '')

```suggestion
    (mkRemovedOptionModule [ "interval" ] "As of prometheus-pihole-exporter 0.3.0 this option no-longer exists.")
```
