From: "ghuntley" <ghuntley@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] boot.initrd.network.tailscale.enable
Date: Sat, 03 Dec 2022 08:55:53 +0000
Message-ID: <204249.rc1038751728@nixpkgs.nixlore.dev>
In-Reply-To: <204249.patch.352f91554320@nixpkgs.nixlore.dev>
References: <204249@nixpkgs.nixlore.dev> <204249.patch.352f91554320@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/204249#discussion_r1038751728
X-GitHub-Login: ghuntley
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/boot/initrd-tailscale.nix b/nixos/modules/system/boot/initrd-tailscale.nix
> @@ -0,0 +1,79 @@
> [...]
> +    boot.initrd.extraUtilsCommandsTest = ''
> +      $out/bin/tailscale --show-gateway
> +    '';
> +
> +    # Add `iproute /bin/ip` to the config, to ensure that openvpn
> +    # is able to set the routes
> +    boot.initrd.network.postCommands = ''
> +      (cat /etc/initrd.ovpn; echo -e '\niproute /bin/ip') | \

TODO:

```
$ tailscale up --login-server=cfg.loginServer --hostname=cfg.hostName --auth-Key=cfg.authKey
```
