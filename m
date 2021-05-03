From: "mjlbach" <mjlbach@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] matrix-dendrite: init at 0.3.11
Date: Mon, 03 May 2021 17:08:00 +0000
Message-ID: <109561.rc625230981@nixpkgs.nixlore.dev>
In-Reply-To: <109561.rc625092072@nixpkgs.nixlore.dev>
References: <109561@nixpkgs.nixlore.dev> <109561.rc625092072@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/109561#discussion_r625230981
X-GitHub-Login: mjlbach
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/matrix-dendrite.nix b/nixos/modules/services/misc/matrix-dendrite.nix
> @@ -0,0 +1,160 @@
> [...]
> +          "--config /run/matrix-dendrite/dendrite.yaml"
> +        ] ++ lib.optionals (cfg.httpPort != null) [
> +          "--http-bind-address :${builtins.toString cfg.httpPort}"
> +        ] ++ lib.optionals (cfg.httpsPort != null) [
> +          "--https-bind-address :${builtins.toString cfg.httpsPort}"
> +        ] ++ lib.optionals (cfg.tlsCert != null && cfg.tlsKey != null) [
> +          "--tls-cert ${cfg.tlsCert}"
> +          "--tls-key ${cfg.tlsKey}"

Fixed, you need to provide tls-cert/tls-key if you bind https. I added additional instructions for generating these keys.
