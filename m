From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] system76-scheduler: init at 2.0.1
Date: Mon, 10 Oct 2022 20:50:39 +0000
Message-ID: <195082.rc991631078@nixpkgs.nixlore.dev>
In-Reply-To: <195082.patch.549fd5352035@nixpkgs.nixlore.dev>
References: <195082@nixpkgs.nixlore.dev> <195082.patch.549fd5352035@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/195082#discussion_r991631078
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/desktops/system76-scheduler.nix b/nixos/modules/services/desktops/system76-scheduler.nix
> @@ -0,0 +1,102 @@
> +{ config, lib, ... }:
> +
> +let
> +  cfg = config.services.system76-scheduler;
> +
> +  readDefaultConfig = path:
> +    lib.fromRON (builtins.unsafeDiscardStringContext (builtins.readFile "${cfg.package}/data/${path}"));

This is using import-from-derivation, which is generally not allowed in nixpkgs. Since the result here is used to build the manual, it means that for every manual build by everybody, the system76 package is downloaded/built and the RON Nix parser run on the config files, which is definitely not okay.

Defaults like these just can't be exposed in the manual.
