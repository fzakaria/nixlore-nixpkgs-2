From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] makeSetupHook: support depsTargetTargetPropagated (fix using hooks when strictDeps)
Date: Sun, 01 Jan 2023 06:42:20 +0000
Message-ID: <208537.rc1059712183@nixpkgs.nixlore.dev>
In-Reply-To: <208537.patch.680309fc9ca3@nixpkgs.nixlore.dev>
References: <208537@nixpkgs.nixlore.dev> <208537.patch.680309fc9ca3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/208537#discussion_r1059712183
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/trivial-builders.nix b/pkgs/build-support/trivial-builders.nix
> @@ -559,10 +559,22 @@ rec {
> [...]
>     */
> -  makeSetupHook = { name ? "hook", deps ? [], substitutions ? {}, meta ? {}, passthru ? {} }: script:
> +  makeSetupHook =
> +    { name ? "hook"
> +    , substitutions ? { }
> +    , meta ? { }
> +    , passthru ? { }
> +    , deps ? [ ]

Why change the ordering? It does not appear to be alphabetical nor does it follow the [common order for `mkDerivation`](https://github.com/jtojnar/nixpkgs-hammering/blob/1b038ef38fececb39b65a4cdfa7273ed9d9359b4/explanations/attribute-ordering.md).
