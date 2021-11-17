From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/rtsp-simple-server: init
Date: Wed, 17 Nov 2021 12:50:09 +0000
Message-ID: <146329.rc751208891@nixpkgs.nixlore.dev>
In-Reply-To: <146329.rc750792062@nixpkgs.nixlore.dev>
References: <146329@nixpkgs.nixlore.dev> <146329.rc750792062@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/146329#discussion_r751208891
X-GitHub-Login: aanderse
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

If you don't place the file under `/etc` then this will just magically work. By referencing the path in the nix store in `ExecStart` that gives your `.service` file a string that changes whenever the configuration file changes.

Please note that `reloadIfChanged` is usually a "bad idea" from a security standpoint. When a new version is released because of a major security vulnerability users don't get the update unless they reboot/manually restart the service.
