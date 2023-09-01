From: "zaldnoay" <zaldnoay@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Adding a frp client and server module with a test
Date: Fri, 01 Sep 2023 03:49:03 +0000
Message-ID: <235419.rc1312507964@nixpkgs.nixlore.dev>
In-Reply-To: <235419.rc1214217220@nixpkgs.nixlore.dev>
References: <235419@nixpkgs.nixlore.dev> <235419.rc1214217220@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/235419#discussion_r1312507964
X-GitHub-Login: zaldnoay
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/frp-client.nix b/nixos/modules/services/networking/frp-client.nix
> @@ -0,0 +1,82 @@
> [...]
> +        '';
> +      };
> +    };
> +  };
> +
> +  config = lib.mkIf cfg.enable {
> +    environment = {
> +      etc."frpc.ini".source = settingsFormat.generate "frpc.ini" cfg.settings;

I suggest to put the configuration in the `/etc/` directory the following subdirectories, such as `/etc/frp/frpc.ini`. Or as Jian-lin said put it into systemd `ExecStart`.
