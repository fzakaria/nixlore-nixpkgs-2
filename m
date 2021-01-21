From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] matrix-dendrite: init at 0.3.11
Date: Thu, 21 Jan 2021 21:55:17 +0000
Message-ID: <109561.rc562222785@nixpkgs.nixlore.dev>
In-Reply-To: <109561.patch.ff43bbe53e37@nixpkgs.nixlore.dev>
References: <109561@nixpkgs.nixlore.dev> <109561.patch.ff43bbe53e37@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/109561#discussion_r562222785
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/matrix-dendrite.nix b/nixos/modules/services/misc/matrix-dendrite.nix
> @@ -0,0 +1,179 @@
> [...]
> +        Configuration for dendrite, see:
> +        <link xlink:href="https://github.com/matrix-org/dendrite"/>
> +      '';
> +    };
> +  };
> +
> +  config = lib.mkMerge [
> +    (lib.mkIf cfg.enable {

This `mkMerge`/`mkIf` structure is a bit hard to understand. I suggest this instead:
```nix
{
  config = lib.mkIf cfg.enable {
    systemd.services.matrix-dendrite = { ... };
    systemd.services.matrix-dendrite-key-generator =
      lib.mkIf (cfg.generate_private_key || cfg.tls_cert != null || cfg.tls_key != null) { ... };
  };
}
```
