From: "onny" <onny@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/maddy: Add module for maddy
Date: Fri, 17 Sep 2021 15:25:21 +0000
Message-ID: <137260.rc711151856@nixpkgs.nixlore.dev>
In-Reply-To: <137260.rc711025313@nixpkgs.nixlore.dev>
References: <137260@nixpkgs.nixlore.dev> <137260.rc711025313@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/137260#discussion_r711151856
X-GitHub-Login: onny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/mail/maddy.nix b/nixos/modules/services/mail/maddy.nix
> @@ -0,0 +1,229 @@
> [...]
> +
> +    environment.etc."maddy/maddy.conf" = {
> +      text = ''
> +        $(hostname) = ${cfg.hostname}
> +        $(primary_domain) = ${cfg.primaryDomain}
> +        $(local_domains) = ${toString cfg.localDomains}
> +        hostname ${cfg.hostname}
> +        ${cfg.config}

Not sure about this. It is not really a default config since it is running without TLS and shouldn't be used in production. But it is a minimal config which just works and is useful for testing. If you would want to use a configuration for a production server, you would have to adapt or change several lines, so one could overwrite `config` completely.
Additionally I would like to add further config attributes to this module in the future, so an `extraConfig` would make more sense.
