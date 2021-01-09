From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] pomerium: init at 0.13.3
Date: Sat, 09 Jan 2021 19:20:47 +0000
Message-ID: <108745.rc554462568@nixpkgs.nixlore.dev>
In-Reply-To: <108745.rc553924355@nixpkgs.nixlore.dev>
References: <108745@nixpkgs.nixlore.dev> <108745.rc553924355@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108745#discussion_r554462568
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

Yeah... you know what I do agree. I didn't like the added complexity to the `httpd` (it's already big enough) but what you did is the **proper** solution.

We should stick with what you did. Thanks @m1cr0man. Sorry for steering you in the wrong direction @lukegb.
