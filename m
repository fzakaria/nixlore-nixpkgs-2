From: "cole-h" <cole-h@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pihole-ftl: init at 5.8.1
Date: Tue, 18 May 2021 15:39:29 +0000
Message-ID: <108055.rc634506834@nixpkgs.nixlore.dev>
In-Reply-To: <108055.rc633965494@nixpkgs.nixlore.dev>
References: <108055@nixpkgs.nixlore.dev> <108055.rc633965494@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108055#discussion_r634506834
X-GitHub-Login: cole-h
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/pihole-ftl.nix b/nixos/modules/services/networking/pihole-ftl.nix
> @@ -0,0 +1,102 @@
> [...]
> +    systemd.tmpfiles.rules = [
> +      "d '${stateDir}' 0700 pihole pihole - -"
> +      "f '${confFile}' 0400 pihole pihole - '${cfg.config}'"
> +      "f '${logFile}' 0700 pihole pihole - -"
> +    ];
> +
> +    # pihole-ftl conflicts with dnsmasq
> +    services.dnsmasq.enable = false;

Ah, yes, that's a much, much better solution!

I completely forgot we had assertions haha. We definitely don't want to be *disabling* stuff in a user's config.
