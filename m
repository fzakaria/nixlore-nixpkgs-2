From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/mbim-network: init
Date: Tue, 23 Jun 2020 19:48:24 +0000
Message-ID: <91372.rc444467066@nixpkgs.nixlore.dev>
In-Reply-To: <91372.patch.e39e79017bc8@nixpkgs.nixlore.dev>
References: <91372@nixpkgs.nixlore.dev> <91372.patch.e39e79017bc8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/91372#discussion_r444467066
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/mbim-network.nix b/nixos/modules/services/networking/mbim-network.nix
> @@ -0,0 +1,127 @@
> [...]
> +          ${optionalString (apnUser != "") "APN_USER=${apnUser}"}
> +          ${optionalString (apnPass != "") "APN_PASS=${apnPass}"}
> +          ${optionalString (apnAuth != "") "APN_AUTH=${apnAuth}"}
> +        '';
> +
> +      # Mimic the format of the commands run by mbim-network, including the
> +      # optional use of mbim-proxy.
> +      cliCmd = "${getBin pkgs.libmbim}/bin/mbimcli -d ${name}${

This looks a bit oddly formatted. probably best to have a separate binding`getBin pkgs.libmbim` in a separate binding, we use it multiple times anyways.
