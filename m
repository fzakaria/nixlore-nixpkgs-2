From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] makeSetupHook: support depsTargetTargetPropagated (fix using hooks when strictDeps)
Date: Sun, 01 Jan 2023 06:46:21 +0000
Message-ID: <208537.rc1059712477@nixpkgs.nixlore.dev>
In-Reply-To: <208537.patch.680309fc9ca3@nixpkgs.nixlore.dev>
References: <208537@nixpkgs.nixlore.dev> <208537.patch.680309fc9ca3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/208537#discussion_r1059712477
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/trivial-builders.nix b/pkgs/build-support/trivial-builders.nix
> @@ -559,10 +559,22 @@ rec {
> [...]
> +    # these will be buildInputs
> +    , depsTargetTargetPropagated ? [ ]
> +    }: script:
>      runCommand name
>        (substitutions // {
>          inherit meta;
> +        inherit depsTargetTargetPropagated;
> +        propagatedBuildInputs = assert (lib.assertMsg (lib.isList deps) "deps argument to makeSetupHook must be a list. content: ${toString deps}"); deps ++ propagatedBuildInputs;

I would go for a soft deprecation (using a `trace`) first so that external consumers can adapt.

And while at it we might as well deprecate `deps` in favour of `propagatedBuildInputs`.
