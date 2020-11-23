From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] wsdd: init at 0.6.2
Date: Mon, 23 Nov 2020 13:28:07 +0000
Message-ID: <104520.rc528702266@nixpkgs.nixlore.dev>
In-Reply-To: <104520@nixpkgs.nixlore.dev>
References: <104520@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/104520#discussion_r528702266
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/samba.nix b/nixos/tests/samba.nix
> @@ -5,34 +5,52 @@ import ./make-test-python.nix ({ pkgs, ... }:
> [...]
> +        enable = true;
> +        interface = "eth1";
> +        workgroup = "WORKGROUP";
> +        hostname = "SERVER-WSDD";
> +        extraOptions = [ "--verbose" ];
> +      };
> +      networking.firewall.allowedTCPPorts = [ 5357 ];
> +      networking.firewall.allowedUDPPorts = [ 3702 ];

Same here, comment this is only necessary for discovery.
