From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/prometheus: fix systemd collector for node-exporter
Date: Tue, 12 Oct 2021 19:02:06 +0000
Message-ID: <141328.rc727412968@nixpkgs.nixlore.dev>
In-Reply-To: <141328.patch.629eddd06149@nixpkgs.nixlore.dev>
References: <141328@nixpkgs.nixlore.dev> <141328.patch.629eddd06149@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/141328#discussion_r727412968
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/monitoring/prometheus/exporters/node.nix b/nixos/modules/services/monitoring/prometheus/exporters/node.nix
> @@ -35,6 +35,10 @@ in
>            ${concatMapStringsSep " " (x: "--no-collector." + x) cfg.disabledCollectors} \
>            --web.listen-address ${cfg.listenAddress}:${toString cfg.port} ${concatStringsSep " " cfg.extraFlags}
>        '';
> +      RestrictAddressFamilies = [
> +        # Need AF_UNIX to collect data

```suggestion
        # Need AF_UNIX to talk to dbus (e.g. for systemd exporter).
```
