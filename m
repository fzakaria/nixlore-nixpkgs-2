From: "devusb" <devusb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/atuin: init module
Date: Fri, 16 Dec 2022 02:52:52 +0000
Message-ID: <205712.rc1050323625@nixpkgs.nixlore.dev>
In-Reply-To: <205712.rc1047442601@nixpkgs.nixlore.dev>
References: <205712@nixpkgs.nixlore.dev> <205712.rc1047442601@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/205712#discussion_r1050323625
X-GitHub-Login: devusb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/atuin.nix b/nixos/modules/services/misc/atuin.nix
> @@ -0,0 +1,87 @@
> [...]
> +        ATUIN_CONFIG_DIR = "/run/atuin"; # required to start, but not used as configuration is via environment variables
> +      };
> +    };
> +
> +    networking.firewall = mkIf cfg.openFirewall {
> +      allowedTCPPorts = [ cfg.port ];
> +    };
> +

Believe it does based on using `serviceConfig.DynamicUser = true`; output from `ps aux`:
https://user-images.githubusercontent.com/4951663/208011204-ed17c928-666c-4c3f-8225-8001114311fb.png
