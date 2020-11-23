From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] wsdd: init at 0.6.2
Date: Mon, 23 Nov 2020 13:26:54 +0000
Message-ID: <104520.rc528701549@nixpkgs.nixlore.dev>
In-Reply-To: <104520@nixpkgs.nixlore.dev>
References: <104520@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/104520#discussion_r528701549
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/samba.nix b/nixos/tests/samba.nix
> @@ -5,34 +5,52 @@ import ./make-test-python.nix ({ pkgs, ... }:
> [...]
> +        "/public" = {
> +          fsType = "cifs";
> +          device = "//server/public";
> +          options = [ "guest" ];
>          };
> +      };
> +      networking.firewall.allowedTCPPorts = [ 5357 ];
> +      networking.firewall.allowedUDPPorts = [ 3702 ];

We should mention these ports are required for wsdd discovery only. Or maybe entirely put this into another `client_discovery` VM?
