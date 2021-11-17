From: "mkg20001" <mkg20001@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/rtsp-simple-server: init
Date: Wed, 17 Nov 2021 00:30:49 +0000
Message-ID: <146329.rc750792062@nixpkgs.nixlore.dev>
In-Reply-To: <146329.patch.ca82a582d9ee@nixpkgs.nixlore.dev>
References: <146329@nixpkgs.nixlore.dev> <146329.patch.ca82a582d9ee@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/146329#discussion_r750792062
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

not sure if this is right, prob not

application has abbility to reload when config changed without reset, so config is now in /etc, but we'd still need to tell app it changed
