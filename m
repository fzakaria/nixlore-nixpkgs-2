From: "pennae" <pennae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] keyd: add keyd service and test
Date: Sat, 18 Mar 2023 20:29:40 +0000
Message-ID: <221321.rc1141150374@nixpkgs.nixlore.dev>
In-Reply-To: <221321.patch.a2e6f1335bdd@nixpkgs.nixlore.dev>
References: <221321@nixpkgs.nixlore.dev> <221321.patch.a2e6f1335bdd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/221321#discussion_r1141150374
X-GitHub-Login: pennae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/hardware/keyd.nix b/nixos/modules/services/hardware/keyd.nix
> @@ -0,0 +1,75 @@
> [...]
> +          See <https://github.com/rvaiya/keyd"> how to configure.
> +        '';
> +      };
> +    };
> +  };
> +
> +  config = mkIf cfg.enable {
> +    environment.systemPackages = [ pkgs.keyd ];

are users expected to run `keyd` manually? if not this line is not necessary, it doesn't apply to systemd services anyway.
