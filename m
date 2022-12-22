From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stdenv: add `developDerivation`
Date: Thu, 22 Dec 2022 18:34:19 +0000
Message-ID: <206915.rc1055749501@nixpkgs.nixlore.dev>
In-Reply-To: <206915.patch.55124707d7f3@nixpkgs.nixlore.dev>
References: <206915@nixpkgs.nixlore.dev> <206915.patch.55124707d7f3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/206915#discussion_r1055749501
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/stdenv/generic/make-derivation.nix b/pkgs/stdenv/generic/make-derivation.nix
> @@ -478,6 +478,19 @@ in
> [...]
> +     # a build dependency for such a script.
> +     developDerivation = let
> +       argContext = builtins.getContext (toString derivationArg.args);
> +       getEnvSh = import ./get-env.sh.nix;
> +    in
> +      derivation (derivationArg // {
> +        name = "${derivationArg.name}-env";
> +        args = [(builtins.appendContext getEnvSh argContext)];

You're assigning `args` here but no builder, so this would fail if the original derivations builder isn't bash. See how `inputDerivation` below handles this. You should also be able to avoid `getContext` and `appendContext` by copying what `inputDerivation` does.
