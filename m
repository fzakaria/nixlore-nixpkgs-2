From: "delroth" <delroth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Add rtl_433 Prometheus exporter
Date: Fri, 28 Aug 2020 00:54:33 +0000
Message-ID: <96511.rc478772265@nixpkgs.nixlore.dev>
In-Reply-To: <96511.patch.121bc17ab970@nixpkgs.nixlore.dev>
References: <96511@nixpkgs.nixlore.dev> <96511.patch.121bc17ab970@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/96511#discussion_r478772265
X-GitHub-Login: delroth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/monitoring/prometheus/exporters/rtl_433.nix b/nixos/modules/services/monitoring/prometheus/exporters/rtl_433.nix
> @@ -0,0 +1,84 @@
> +{ config, lib, pkgs, options }:
> +
> +with lib;

I'm in general not a big fan of "with", especially for something as broad as "lib". In some cases like for `meta = with lib; {` it's fairly well accepted but here it's not actually saving much imo.
