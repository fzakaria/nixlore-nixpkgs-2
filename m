From: "gaykitty" <gaykitty@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/stargazer: init
Date: Tue, 18 Apr 2023 04:14:57 +0000
Message-ID: <226584.rc1169469574@nixpkgs.nixlore.dev>
In-Reply-To: <226584.rc1169388532@nixpkgs.nixlore.dev>
References: <226584@nixpkgs.nixlore.dev> <226584.rc1169388532@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/226584#discussion_r1169469574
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

Ah yes, my mistake.
