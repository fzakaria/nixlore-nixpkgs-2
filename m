From: "Janik-Haag" <Janik-Haag@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/fastnetmon-advanced: init
Date: Mon, 23 Oct 2023 18:30:22 +0000
Message-ID: <231065.rc1369094838@nixpkgs.nixlore.dev>
In-Reply-To: <231065.patch.bf5f01ee527f@nixpkgs.nixlore.dev>
References: <231065@nixpkgs.nixlore.dev> <231065.patch.bf5f01ee527f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/231065#discussion_r1369094838
X-GitHub-Login: Janik-Haag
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

this is kinda ugly but I don't really see another way on how you would realize it since you said that chroot doesn't work, which should probably be stated in the comment above so if anyone in the future looks at the module again knows why you used `runInLinuxVm`
