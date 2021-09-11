From: "MayNiklas" <MayNiklas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/owncast: init at 0.0.8
Date: Sat, 11 Sep 2021 09:05:54 +0000
Message-ID: <136233.rc706586740@nixpkgs.nixlore.dev>
In-Reply-To: <136233.rc706454209@nixpkgs.nixlore.dev>
References: <136233@nixpkgs.nixlore.dev> <136233.rc706454209@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/136233#discussion_r706586740
X-GitHub-Login: MayNiklas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/owncast.nix b/nixos/modules/services/misc/owncast.nix
> @@ -0,0 +1,101 @@
> [...]
> +
> +    systemd.tmpfiles.rules = [
> +      "L+ '${cfg.dataDir}/static' - - - - ${pkgs.owncast.src}/static"
> +      "C '${cfg.dataDir}/webroot' 0700 - - - ${pkgs.owncast.src}/webroot"
> +    ];
> +
> +    systemd.services.owncast = {
> +      wantedBy = [ "default.target" ];

Thank you! I'm going to change that too!
