From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/dae: init
Date: Sun, 06 Aug 2023 17:08:26 +0000
Message-ID: <247358.rc1285242320@nixpkgs.nixlore.dev>
In-Reply-To: <247358.rc1285237177@nixpkgs.nixlore.dev>
References: <247358@nixpkgs.nixlore.dev> <247358.rc1285237177@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/247358#discussion_r1285242320
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/dae.nix b/nixos/modules/services/networking/dae.nix
> @@ -0,0 +1,42 @@
> [...]
> +      };
> +
> +      serviceConfig = {
> +        User = "root";
> +        ExecStartPre = "${lib.getExe pkgs.dae} validate -c /etc/dae/config.dae";
> +        ExecStart = "${
> +            lib.getExe pkgs.dae
> +          } run --disable-timestamp -c /etc/dae/config.dae";

How about doing `ExecStart = "${lib.getExe cfp.package} run --disable-timestamp -c /etc/dae/config.dae";`

Just like it's done in [here](https://github.com/NixOS/nixpkgs/blob/aad0e18f8d86daf57cfb30e13958f70b6a73705c/nixos/modules/services/web-apps/guacamole-server.nix#L75). You will need to add the `package` config attribute, like in [here](https://github.com/NixOS/nixpkgs/blob/aad0e18f8d86daf57cfb30e13958f70b6a73705c/nixos/modules/services/web-apps/guacamole-server.nix#L13).
