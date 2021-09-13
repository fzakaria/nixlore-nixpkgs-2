From: "fufexan" <fufexan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/owncast: init at 0.0.8
Date: Mon, 13 Sep 2021 10:51:20 +0000
Message-ID: <136233.rc707220633@nixpkgs.nixlore.dev>
In-Reply-To: <136233.rc706615311@nixpkgs.nixlore.dev>
References: <136233@nixpkgs.nixlore.dev> <136233.rc706615311@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/136233#discussion_r707220633
X-GitHub-Login: fufexan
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

@aanderse what about something like [this](https://github.com/ngi-nix/owncast/tree/flake/flake.nix#L49)? I've been working on this same package + service before knowing about this PR, and I've done things a little differently.

The benefit of my approach is that the package will create the appropriate files regardless where it's run from, and even without being a service.
