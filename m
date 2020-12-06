From: "pacien" <pacien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/tinc: rfc42 and tests
Date: Sun, 06 Dec 2020 15:42:56 +0000
Message-ID: <106073.rc537064315@nixpkgs.nixlore.dev>
In-Reply-To: <106073.patch.6cd975094d9e@nixpkgs.nixlore.dev>
References: <106073@nixpkgs.nixlore.dev> <106073.patch.6cd975094d9e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/106073#discussion_r537064315
X-GitHub-Login: pacien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/tinc/default.nix b/nixos/tests/tinc/default.nix
> @@ -0,0 +1,138 @@
> [...]
> +
> +    makeTincHost = name: { subnet, extraConfig ? { } }: lib.mkMerge [
> +      {
> +        subnets = [{ address = subnet; }];
> +        settings = {
> +          Ed25519PublicKey = snakeoil-keys.${name}.ed25519Public;
> +        };
> +        publicKey = snakeoil-keys.${name}.rsaPublic;

```suggestion
        rsaPublicKey = snakeoil-keys.${name}.rsaPublic;
```
