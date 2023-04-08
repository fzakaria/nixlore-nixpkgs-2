From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Ipu6 hardware module
Date: Sat, 08 Apr 2023 19:54:41 +0000
Message-ID: <225292.rc1161151331@nixpkgs.nixlore.dev>
In-Reply-To: <225292.patch.dd33a7a9b9a9@nixpkgs.nixlore.dev>
References: <225292@nixpkgs.nixlore.dev> <225292.patch.dd33a7a9b9a9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/225292#discussion_r1161151331
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/video/v4l2-relayd.nix b/nixos/modules/services/video/v4l2-relayd.nix
> @@ -0,0 +1,196 @@
> [...]
> +          ${kernelPackages.v4l2loopback.bin}/bin/v4l2loopback-ctl delete $(cat $V4L2_DEVICE_FILE)
> +          rm -rf $(dirname $V4L2_DEVICE_FILE)
> +        '';
> +      };
> +
> +      mkInstanceServices = instances: listToAttrs (map
> +        (instance:
> +          nameValuePair "v4l2-relayd-${instance.name}" (mkInstanceService instance)

```suggestion
          nameValuePair "v4l2-relayd-${escapeSystemdPath instance.name}" (mkInstanceService instance)
```

Just to make sure instance names are compatible with systemd unit naming rules.

Comes out of `utils`.
