From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/sslh: update and refactor for RFC42
Date: Sun, 29 Oct 2023 15:05:39 +0000
Message-ID: <245855.rc1375454519@nixpkgs.nixlore.dev>
In-Reply-To: <245855.patch.7ecac99da756@nixpkgs.nixlore.dev>
References: <245855@nixpkgs.nixlore.dev> <245855.patch.7ecac99da756@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/245855#discussion_r1375454519
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/sslh.nix b/nixos/modules/services/networking/sslh.nix
> @@ -5,81 +5,131 @@ with lib;
> [...]
> +    };
> +
> +    settings = mkOption {
> +      type = types.submodule {
> +        freeformType = configFormat.type;
> +
> +        options.timeout = mkOption {
> +          type = types.int;

Assuming timeout of `0` is possible as well.

```suggestion
          type = types.ints.unsigned;
```
