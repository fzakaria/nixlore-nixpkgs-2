From: "m1cr0man" <m1cr0man@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] pomerium: init at 0.13.3
Date: Sat, 09 Jan 2021 15:13:09 +0000
Message-ID: <108745.rc554437533@nixpkgs.nixlore.dev>
In-Reply-To: <108745.rc553924355@nixpkgs.nixlore.dev>
References: <108745@nixpkgs.nixlore.dev> <108745.rc553924355@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108745#discussion_r554437533
X-GitHub-Login: m1cr0man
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

After sleeping on this, I actually think it's a good idea to keep this. Using the postRun script isn't the most elegant way of reloading a service that depends on cert renewal. In particular it's not possible to collate reloads into one with the postRun script (if you have multiple certs), which is a big part of what this service config does. Sorry for the change of mind, but I hope you agree?
