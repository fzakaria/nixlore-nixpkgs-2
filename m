From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] pomerium: init at 0.13.3
Date: Sat, 16 Jan 2021 04:12:49 +0000
Message-ID: <108745.rc558803288@nixpkgs.nixlore.dev>
In-Reply-To: <108745.rc553924355@nixpkgs.nixlore.dev>
References: <108745@nixpkgs.nixlore.dev> <108745.rc553924355@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108745#discussion_r558803288
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-servers/pomerium.nix b/nixos/modules/services/web-servers/pomerium.nix
> @@ -0,0 +1,665 @@
> [...]
> +      };
> +    };
> +
> +    # postRun hooks on cert renew can't be used to restart Nginx since renewal
> +    # runs as the unprivileged acme user. sslTargets are added to wantedBy + before
> +    # which allows the acme-finished-$cert.target to signify the successful updating
> +    # of certs end-to-end.
> +    systemd.services.pomerium-config-reload = mkIf (cfg.useACMEHost != null) {

@lukegb I'm very sorry I steered you wrong here. Can you please put the code you originally had back here?
