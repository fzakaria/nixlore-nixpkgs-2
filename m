From: "lheckemann" <lheckemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] unifi-poller: add service and prometheus-exporter
Date: Tue, 01 Sep 2020 11:15:19 +0000
Message-ID: <96830.rc481060992@nixpkgs.nixlore.dev>
In-Reply-To: <96830.patch.b381aacbba16@nixpkgs.nixlore.dev>
References: <96830@nixpkgs.nixlore.dev> <96830.patch.b381aacbba16@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/96830#discussion_r481060992
X-GitHub-Login: lheckemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/monitoring/unifi-poller.nix b/nixos/modules/services/monitoring/unifi-poller.nix
> @@ -0,0 +1,227 @@
> +{ config, lib, ... }:
> +
> +with lib;
> +
> +let
> +  cfg = config.services.unifi-poller;
> +
> +  configFile = pkgs.writeText "up.json" (generators.toJSON {} {

Is `up.json` the conventional name for this file? If not, I'd suggest a more descriptive name like `unifi-poller.json` which makes the purpose of the file more obvious when looking at the store path.
