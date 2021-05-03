From: "mjlbach" <mjlbach@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] matrix-dendrite: init at 0.3.11
Date: Mon, 03 May 2021 17:13:25 +0000
Message-ID: <109561.rc625234147@nixpkgs.nixlore.dev>
In-Reply-To: <109561.rc625232095@nixpkgs.nixlore.dev>
References: <109561@nixpkgs.nixlore.dev> <109561.rc625232095@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/109561#discussion_r625234147
X-GitHub-Login: mjlbach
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

I changed it, I'm not sure how it works to be honest, I haven't tried using a reverse proxy for dendrite, but my understanding was the TLS key of the proxy was used instead.
