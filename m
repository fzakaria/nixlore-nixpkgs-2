From: "pennae" <pennae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Add headscale module
Date: Thu, 27 Jan 2022 22:30:02 +0000
Message-ID: <157046.rc794055302@nixpkgs.nixlore.dev>
In-Reply-To: <157046.patch.00db4205fbb2@nixpkgs.nixlore.dev>
References: <157046@nixpkgs.nixlore.dev> <157046.patch.00db4205fbb2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/157046#discussion_r794055302
X-GitHub-Login: pennae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/headscale.nix b/nixos/modules/services/networking/headscale.nix
> @@ -0,0 +1,486 @@
> [...]
> +    # OpenID Connect
> +    oidc = {
> +      issuer = cfg.openIdConnect.issuer;
> +      client_id = cfg.openIdConnect.clientId;
> +      domain_map = cfg.openIdConnect.domainMap;
> +    };
> +
> +    tls_letsencrypt_hostname = mkNotNull cfg.tls.letsencrypt.hostname;

this key (and all others that use `mkNotNull`) will be set to empty lists if the corresponding `cfg` attribute is null. can headscale handle that? if not it's better to use `// optionalAttrs (...) { ... }` chains to add these optional attributes.
