From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/gnunet: use public $TMPDIR
Date: Thu, 19 Aug 2021 17:31:13 +0000
Message-ID: <134070.rc692344011@nixpkgs.nixlore.dev>
In-Reply-To: <134070.patch.59d7d726f11b@nixpkgs.nixlore.dev>
References: <134070@nixpkgs.nixlore.dev> <134070.patch.59d7d726f11b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/134070#discussion_r692344011
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/gnunet.nix b/nixos/modules/services/networking/gnunet.nix
> @@ -6,12 +6,15 @@ let
>  
>    cfg = config.services.gnunet;
>  
> -  homeDir = "/var/lib/gnunet";
> +  stateDir = "/var/lib/gnunet";
>  
> -  configFile = with cfg; pkgs.writeText "gnunetd.conf"
> +  configFile = with cfg;

This module is just *begging* for a `settings` option! Any takers?
