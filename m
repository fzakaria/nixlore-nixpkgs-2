From: "gaykitty" <gaykitty@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/stargazer: init
Date: Tue, 18 Apr 2023 01:03:09 +0000
Message-ID: <226584.rc1169389951@nixpkgs.nixlore.dev>
In-Reply-To: <226584.rc1169388532@nixpkgs.nixlore.dev>
References: <226584@nixpkgs.nixlore.dev> <226584.rc1169388532@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/226584#discussion_r1169389951
X-GitHub-Login: gaykitty
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-servers/stargazer.nix b/nixos/modules/services/web-servers/stargazer.nix
> @@ -0,0 +1,197 @@
> [...]
> +    response-timeout = ${toString cfg.responseTimeout}
> +
> +    [:tls]
> +    store = ${toString cfg.store}
> +    organization = ${cfg.certOrg}
> +    gen-certs = ${boolToString cfg.genCerts}
> +    regen-certs = ${boolToString cfg.regenCerts}
> +    ${if cfg.certLifetime == "0" then "" else cfg.certLifetime}

No, the value is supposed to be an amount of time like 3y for 3 years. There is always a letter at the end. The only way to have an infinate lifetime is to not include that parameter at all. Is there a better way to do an optional parameter?
