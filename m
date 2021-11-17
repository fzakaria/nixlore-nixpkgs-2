From: "mkg20001" <mkg20001@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/rtsp-simple-server: init
Date: Wed, 17 Nov 2021 17:03:32 +0000
Message-ID: <146329.rc751446909@nixpkgs.nixlore.dev>
In-Reply-To: <146329.rc750792062@nixpkgs.nixlore.dev>
References: <146329@nixpkgs.nixlore.dev> <146329.rc750792062@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/146329#discussion_r751446909
X-GitHub-Login: mkg20001
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/video/rtsp-simple-server.nix b/nixos/modules/services/video/rtsp-simple-server.nix
> @@ -0,0 +1,70 @@
> [...]
> +  };
> +
> +  config = mkIf (cfg.enable) {
> +    environment.etc."rtsp-simple-server.yaml".source = format.generate "rtsp-simple-server.yaml" cfg.settings;
> +
> +    systemd.services.rtsp-simple-server = {
> +      environment = cfg.env;
> +      reloadIfChanged = true;

> By referencing the path in the nix store in ExecStart that gives your .service file a string that changes whenever the configuration file changes.

yes but wouldn't that restart the app instead of reloading it?

also need to check again if app might actually be smart enough to figure out the symlink changed
