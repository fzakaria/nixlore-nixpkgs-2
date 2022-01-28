From: "kradalby" <kradalby@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Add headscale module
Date: Fri, 28 Jan 2022 09:57:55 +0000
Message-ID: <157046.rc794357675@nixpkgs.nixlore.dev>
In-Reply-To: <157046.patch.00db4205fbb2@nixpkgs.nixlore.dev>
References: <157046@nixpkgs.nixlore.dev> <157046.patch.00db4205fbb2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/157046#discussion_r794357675
X-GitHub-Login: kradalby
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/headscale.nix b/nixos/modules/services/networking/headscale.nix
> @@ -0,0 +1,462 @@
> [...]
> +      };
> +
> +      privateKeyFile = mkOption {
> +        type = types.path;
> +        description = ''
> +          Path to private key file, generated automatically if it does not exist.
> +        '';
> +      };

I am actually contemplating if there should be a:

```
default = "${dataDir}/private.key";
```

My reasoning is that if you dont have a key, headscale will create one. ATM there is no headscale cli/tool to create this key to put it in your secret management.

I have filed a ticket for such a CLI option to exist: https://github.com/juanfont/headscale/issues/286
