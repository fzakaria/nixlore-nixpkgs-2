From: "symphorien" <symphorien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/mbim-network: init
Date: Wed, 24 Jun 2020 11:18:20 +0000
Message-ID: <91372.rc444822450@nixpkgs.nixlore.dev>
In-Reply-To: <91372.patch.e39e79017bc8@nixpkgs.nixlore.dev>
References: <91372@nixpkgs.nixlore.dev> <91372.patch.e39e79017bc8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/91372#discussion_r444822450
X-GitHub-Login: symphorien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/mbim-network.nix b/nixos/modules/services/networking/mbim-network.nix
> @@ -0,0 +1,126 @@
> [...]
> +with lib;
> +
> +let
> +  cfg = config.services.mbim-network;
> +
> +  # Transforms "/dev/cdc-wdm0" into "mbim-network-dev-cdc-wdm0" for file and
> +  # systemd unit names.
> +  cleanName = name: "mbim-network${replaceStrings [ "/" ] [ "-" ] name}";

maybe you can use escapeSystemdPath in nixos/lib/utils instead ?
