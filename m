From: "yu-re-ka" <yu-re-ka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/fastnetmon-advanced: init
Date: Mon, 23 Oct 2023 19:40:00 +0000
Message-ID: <231065.rc1369187437@nixpkgs.nixlore.dev>
In-Reply-To: <231065.rc1369094838@nixpkgs.nixlore.dev>
References: <231065@nixpkgs.nixlore.dev> <231065.rc1369094838@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/231065#discussion_r1369187437
X-GitHub-Login: yu-re-ka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/fastnetmon-advanced.nix b/nixos/modules/services/networking/fastnetmon-advanced.nix
> @@ -0,0 +1,204 @@
> +{ config, lib, pkgs, ... }:
> +
> +let
> +  cfg = config.services.fastnetmon-advanced;
> +  settingsFormat = pkgs.formats.yaml { };
> +
> +  # obtain the default configs by starting up ferretdb and fcli in a VM
> +  default_configs = pkgs.vmTools.runInLinuxVM (pkgs.runCommand "default-configs" {} ''

I tried again and proot -0 does indeed work, so we no longer need runInLinuxVM
