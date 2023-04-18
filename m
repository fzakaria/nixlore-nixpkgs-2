From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/stargazer: init
Date: Tue, 18 Apr 2023 01:51:20 +0000
Message-ID: <226584.rc1169409442@nixpkgs.nixlore.dev>
In-Reply-To: <226584.rc1169388532@nixpkgs.nixlore.dev>
References: <226584@nixpkgs.nixlore.dev> <226584.rc1169388532@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/226584#discussion_r1169409442
X-GitHub-Login: AndersonTorres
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

Oh, the time parameter is written as a string? Curious.

Nonetheless, I believe you should use optionalString:

 ```suggestion
    ${optionalString (cfg.certLifetime != "0") cfg.certLifetime}
```

P.S.: shouldn't this be something like 

 ```suggestion
    cert-lifetime = ${optionalString (cfg.certLifetime != "0") cfg.certLifetime}
```

?
