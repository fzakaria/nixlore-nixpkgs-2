From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zola: aarch64-darwin support
Date: Wed, 29 Sep 2021 21:50:59 +0000
Message-ID: <139769.rc718910580@nixpkgs.nixlore.dev>
In-Reply-To: <139769.rc718823467@nixpkgs.nixlore.dev>
References: <139769@nixpkgs.nixlore.dev> <139769.rc718823467@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/139769#discussion_r718910580
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/zola/default.nix b/pkgs/applications/misc/zola/default.nix
> @@ -13,9 +24,18 @@ rustPlatform.buildRustPackage rec {
> [...]
> +    cmake
> +    pkg-config
> +    installShellFiles
> +  ];
> +  buildInputs = [
> +    openssl
> +    oniguruma
> +  ] ++ lib.optional stdenv.isDarwin [

> Isn't this invalid?

I am not sure what actually happens but unless you eval on darwin we don't know. Maybe it is flattened at some point or eval fails on darwin entirely.

> How does this even build in the first place, if so?

Nix evals lazy and everything after lib.optional(s) is not considered on Linux.
