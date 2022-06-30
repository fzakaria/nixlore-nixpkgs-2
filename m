From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] lib.types, formats: Introduce a new `secret` type and use it for generalized secret replacements in `pkgs.formats`
Date: Thu, 30 Jun 2022 10:44:28 +0000
Message-ID: <179471.rc910877748@nixpkgs.nixlore.dev>
In-Reply-To: <179471.patch.b1a07bc5f05f@nixpkgs.nixlore.dev>
References: <179471@nixpkgs.nixlore.dev> <179471.patch.b1a07bc5f05f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/179471#discussion_r910877748
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/types.nix b/lib/types.nix
> @@ -105,6 +105,17 @@ rec {
> [...]
> +  isSecret = isType "secret";
> +  mkSecret = path:
> +    assert lib.assertMsg (types.path.check path)
> +      "lib.mkSecret: argument must be a path";
> +    {
> +      _type = "secret";
> +      _secret = path;
> +    };

Seems like a good idea to disallow path-typed values, as those can be accidentally added to the store. Strings containing paths don't carry such a risk.

Perhaps also disallow store paths, as those are typically evidence of such an accident as well.

For vm tests, store paths may be quite convenient, so you could add an `unsafeSecretInStore` function that circumvents the check.

@infinisil has done work similar work in
 - https://github.com/NixOS/nixpkgs/pull/78640
 
 The name `secretPath` *may* be better, depending on how we want this type to evolve. If we add support for secrets from a command invocation, `secret` is better.
