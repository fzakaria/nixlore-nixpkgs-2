From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/owncast: init at 0.0.8
Date: Sun, 19 Sep 2021 15:35:21 +0000
Message-ID: <136233.rc711762749@nixpkgs.nixlore.dev>
In-Reply-To: <136233.rc706615311@nixpkgs.nixlore.dev>
References: <136233@nixpkgs.nixlore.dev> <136233.rc706615311@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/136233#discussion_r711762749
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/owncast.nix b/nixos/modules/services/misc/owncast.nix
> @@ -0,0 +1,96 @@
> [...]
> +  };
> +
> +  config = mkIf cfg.enable {
> +
> +    systemd.tmpfiles.rules = [
> +      "L+ '${cfg.dataDir}/static' - - - - ${pkgs.owncast.src}/static"
> +      "C '${cfg.dataDir}/webroot' 0700 - - - ${pkgs.owncast.src}/webroot"
> +    ];

@fufexan I like that. Awesome.
