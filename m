From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] matrix-dendrite: init at 0.3.11
Date: Mon, 03 May 2021 13:39:14 +0000
Message-ID: <109561.rc625092072@nixpkgs.nixlore.dev>
In-Reply-To: <109561.patch.ff43bbe53e37@nixpkgs.nixlore.dev>
References: <109561@nixpkgs.nixlore.dev> <109561.patch.ff43bbe53e37@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/109561#discussion_r625092072
X-GitHub-Login: infinisil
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

How are these options related? Can HTTPS be enabled without giving a TLS cert/key? Maybe an assertion like
```nix
{
  assertions = [{
    assertion = httpsPort != null -> (tlsCert != null && tlsKey != null);
    message = "...";
  }];
}
```

is appropriate. And then you could also do
```suggestion
        ] ++ lib.optionals (cfg.httpsPort != null) [
          "--https-bind-address :${builtins.toString cfg.httpsPort}"
          "--tls-cert ${cfg.tlsCert}"
          "--tls-key ${cfg.tlsKey}"
```
