From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/owncast: init at 0.0.8
Date: Fri, 10 Sep 2021 20:32:50 +0000
Message-ID: <136233.rc706454209@nixpkgs.nixlore.dev>
In-Reply-To: <136233.patch.1f934dad304e@nixpkgs.nixlore.dev>
References: <136233@nixpkgs.nixlore.dev> <136233.patch.1f934dad304e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/136233#discussion_r706454209
X-GitHub-Login: aanderse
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

You want `multi-user.target` instead.
