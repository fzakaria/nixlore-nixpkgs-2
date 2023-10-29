From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/sslh: update and refactor for RFC42
Date: Sun, 29 Oct 2023 15:04:56 +0000
Message-ID: <245855.rc1375454426@nixpkgs.nixlore.dev>
In-Reply-To: <245855.patch.7ecac99da756@nixpkgs.nixlore.dev>
References: <245855@nixpkgs.nixlore.dev> <245855.patch.7ecac99da756@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/245855#discussion_r1375454426
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/sslh.nix b/nixos/modules/services/networking/sslh.nix
> @@ -5,81 +5,131 @@ with lib;
> [...]
> +            Whether the services behind sslh (Apache, sshd and so on) will see the
> +            external IP and ports as if the external world connected directly to
> +            them.
> +          '';
> +        };
> +
> +        options.verbose-connections = mkOption {
> +          type = types.enum [ 0 1 2 3 4 ];

This is sort of a nit since both of these options work, but I feel like it's more semantically correct to look at this as a discrete range from least verbose to most verbose. Therefore, I think this would be more fitting

```suggestion
          type = types.ints.between 0 4;
```
