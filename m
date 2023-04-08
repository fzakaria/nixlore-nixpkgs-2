From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Ipu6 hardware module
Date: Sat, 08 Apr 2023 19:55:11 +0000
Message-ID: <225292.rc1161151430@nixpkgs.nixlore.dev>
In-Reply-To: <225292.patch.dd33a7a9b9a9@nixpkgs.nixlore.dev>
References: <225292@nixpkgs.nixlore.dev> <225292.patch.dd33a7a9b9a9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/225292#discussion_r1161151430
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/video/v4l2-relayd.nix b/nixos/modules/services/video/v4l2-relayd.nix
> @@ -0,0 +1,196 @@
> [...]
> +          PrivateNetwork = true;
> +          PrivateTmp = true;
> +          LimitNPROC = 1;
> +        };
> +
> +        environment = {
> +          GST_PLUGIN_PATH = makeSearchPathOutput "lib" "lib/gstreamer-1.0" (gst ++ instance.extraPackages);
> +          V4L2_DEVICE_FILE = "/var/run/v4l2-relayd-${instance.name}/device";

```suggestion
          V4L2_DEVICE_FILE = "/run/v4l2-relayd-${instance.name}/device";
```

/va/run is a symlink to /run
