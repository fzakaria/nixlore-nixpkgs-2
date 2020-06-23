From: "mdlayher" <mdlayher@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/mbim-network: init
Date: Tue, 23 Jun 2020 20:06:23 +0000
Message-ID: <91372.rc444476362@nixpkgs.nixlore.dev>
In-Reply-To: <91372.rc444468094@nixpkgs.nixlore.dev>
References: <91372@nixpkgs.nixlore.dev> <91372.rc444468094@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/91372#discussion_r444476362
X-GitHub-Login: mdlayher
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/mbim-network.nix b/nixos/modules/services/networking/mbim-network.nix
> @@ -0,0 +1,127 @@
> [...]
> +    let
> +      # Config file format defined in 'man 1 mbim-network'.
> +      configFile = with dcfg;
> +        pkgs.writeText "${cleanName name}.conf" ''
> +          APN=${apn}
> +          PROXY=${if cfg.proxy then "yes" else "no"}
> +          ${optionalString (apnUser != "") "APN_USER=${apnUser}"}
> +          ${optionalString (apnPass != "") "APN_PASS=${apnPass}"}

Done!
