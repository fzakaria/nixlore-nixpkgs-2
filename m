From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Ipu6 hardware module
Date: Sat, 08 Apr 2023 15:28:14 +0000
Message-ID: <225292.rc1161124991@nixpkgs.nixlore.dev>
In-Reply-To: <225292.patch.dd33a7a9b9a9@nixpkgs.nixlore.dev>
References: <225292@nixpkgs.nixlore.dev> <225292.patch.dd33a7a9b9a9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/225292#discussion_r1161124991
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/video/v4l2-relayd.nix b/nixos/modules/services/video/v4l2-relayd.nix
> @@ -0,0 +1,139 @@
> [...]
> +  ++ optional (ipu6Platform == "ipu6ep") pkgs.gst_all_1.icamerasrc-ipu6ep;
> +
> +in
> +{
> +
> +  options.services.v4l2-relayd = {
> +
> +    enable = mkEnableOption (lib.mdDoc "v4l2-relayd");

Multiple instances could work like this:

```suggestion  
    instances = mkOption {
      type = attrsOf (subdmoule {
        options = {
            enable = mkEnableOption (lib.mdDoc "this v4l2-relayd instance");
            
            # ...
        };
      });
      default = {};
      description = mdDoc ''
        Defintion of v4l2-relayd instances.
      '';
    };
```

And we'd then configure `services.v4l2-relayd.instances.ipu6.enable = true;`
