From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] matrix-dendrite: init at 0.3.11
Date: Mon, 03 May 2021 17:09:51 +0000
Message-ID: <109561.rc625232095@nixpkgs.nixlore.dev>
In-Reply-To: <109561.patch.ff43bbe53e37@nixpkgs.nixlore.dev>
References: <109561@nixpkgs.nixlore.dev> <109561.patch.ff43bbe53e37@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/109561#discussion_r625232095
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/matrix-dendrite.nix b/nixos/modules/services/misc/matrix-dendrite.nix
> @@ -0,0 +1,181 @@
> [...]
> +    };
> +  };
> +
> +  config = lib.mkIf cfg.enable {
> +    assertions = [{
> +      assertion = cfg.httpsPort != null -> (cfg.tlsCert != null && cfg.tlsKey != null);
> +      message = ''
> +        If Dendrite is configured to use https without a reverse proxy, tlsCert and tlsKey must be provided.

```suggestion
        If Dendrite is configured to use https, tlsCert and tlsKey must be provided.
```

Or does using a reverse proxy really not require a TLS key + cert?
