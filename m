From: "Synthetica9" <Synthetica9@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/maddy: Add module for maddy
Date: Fri, 17 Sep 2021 12:47:47 +0000
Message-ID: <137260.rc711026060@nixpkgs.nixlore.dev>
In-Reply-To: <137260.patch.ecd88f91a0aa@nixpkgs.nixlore.dev>
References: <137260@nixpkgs.nixlore.dev> <137260.patch.ecd88f91a0aa@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/137260#discussion_r711026060
X-GitHub-Login: Synthetica9
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/mail/maddy.nix b/nixos/modules/services/mail/maddy.nix
> @@ -0,0 +1,229 @@
> [...]
> +        $(primary_domain) = ${cfg.primaryDomain}
> +        $(local_domains) = ${toString cfg.localDomains}
> +        hostname ${cfg.hostname}
> +        ${cfg.config}
> +      '';
> +    };
> +
> +    users.users.maddy = {

Shouldn't this user only be created if the username is "maddy"?
