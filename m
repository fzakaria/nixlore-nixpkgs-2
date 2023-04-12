From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] rustPlatform.buildRustPackage: support `finalAttrs` style
Date: Wed, 12 Apr 2023 12:55:23 +0000
Message-ID: <194475.rc1164096035@nixpkgs.nixlore.dev>
In-Reply-To: <194475.rc1163670441@nixpkgs.nixlore.dev>
References: <194475@nixpkgs.nixlore.dev> <194475.rc1163670441@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/194475#discussion_r1164096035
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/stdenv/generic/make-derivation.nix b/pkgs/stdenv/generic/make-derivation.nix
> @@ -273,8 +273,10 @@ else let
>         "checkInputs" "installCheckInputs"
>         "__darwinAllowLocalNetworking"
>         "__impureHostDeps" "__propagatedImpureHostDeps"
> -       "sandboxProfile" "propagatedSandboxProfile"]
> -       ++ lib.optional (__structuredAttrs || envIsExportable) "env"))
> +       "sandboxProfile" "propagatedSandboxProfile"
> +       "removeFromBuilderEnv"]

They would still become part of the JSON and part of the hash, causing rebuilds.
For instance, changes to `cargoUpdateHook` were previously masked by the FOD hash, but this reintroduces that value as an unnecessary input dependency that will cause a rebuild even if the FOD hash didn't have to change.

Similarly, you may want to have a "local" variable that only affects the passthru attributes, but isn't a passthru itself; perhaps some configuration for an automatically generated `updateScript`. That could only be expressed by filtering away at least one more attribute.

That said, perhaps the name could be improved by removing the `Env` part; what about `removeFromBuilder`?

It's not a pretty solution, but it's the best we can do when we don't have an alternative place for such attributes. We could have a single attribute like `locals` specifically for this purpose, but that doesn't help with attributes that already exist, and I don't like that it exposes an implementation detail to users. "Local" should be the default behavior of attributes at the root of the argument, but at that point it's not `mkDerivation` anymore.
