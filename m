From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/i2pd: refactor with freeformed submodule (RFC42)
Date: Thu, 29 Jan 2026 07:55:53 +0000
Message-ID: <225601.rc2740393819@nixpkgs.nixlore.dev>
In-Reply-To: <225601.rc2738774713@nixpkgs.nixlore.dev>
References: <225601@nixpkgs.nixlore.dev> <225601.rc2738774713@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/225601#discussion_r2740393819
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/i2pd.nix b/nixos/modules/services/networking/i2pd.nix
> @@ -6,784 +6,544 @@
> [...]
> +                description = "Remote endpoint, I2P hostname or b32.i2p address";
> +              };
> +              inherit (templates) signaturetype i2cp i2p;
> +            };
> +          }
> +        );
> +        default = { };
> +        example = {

> is an attrset or a `literalExpression` the way to go here?

It actually works out of the box so it seems:

https://github.com/user-attachments/assets/8a710257-8e20-41b9-99e4-2d9ba73f8379

Taken when building the manual with:
```
nix build -Lf nixos/release.nix manual.x86_64-linux --builders ''
```
`literalExpression` is needed when you wish to refer to values defined outside of this option, and you want these values to not be replaced with their values when the markdown text is formatted.
