From: "johannwagner" <johannwagner@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/fastnetmon-advanced: init
Date: Mon, 23 Oct 2023 20:14:53 +0000
Message-ID: <231065.rc1369219749@nixpkgs.nixlore.dev>
In-Reply-To: <231065.patch.bf5f01ee527f@nixpkgs.nixlore.dev>
References: <231065@nixpkgs.nixlore.dev> <231065.patch.bf5f01ee527f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/231065#discussion_r1369219749
X-GitHub-Login: johannwagner
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/fastnetmon-advanced.nix b/nixos/modules/services/networking/fastnetmon-advanced.nix
> @@ -0,0 +1,205 @@
> +{ config, lib, pkgs, ... }:
> +
> +let
> +  cfg = config.services.fastnetmon-advanced;
> +  settingsFormat = pkgs.formats.yaml { };
> +
> +  # obtain the default configs by starting up ferretdb and fcli in a derivation
> +  default_configs = pkgs.runCommand "default-configs" {

You might want to add here, that FNM stores its configuration in the database and give some more context here.
You mentioned it in the PR but it is valuable information for maintaining this beast.
