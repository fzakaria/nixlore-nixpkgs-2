From: "winterqt" <winterqt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zola: aarch64-darwin support
Date: Wed, 29 Sep 2021 19:55:26 +0000
Message-ID: <139769.rc718838431@nixpkgs.nixlore.dev>
In-Reply-To: <139769.rc718823467@nixpkgs.nixlore.dev>
References: <139769@nixpkgs.nixlore.dev> <139769.rc718823467@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/139769#discussion_r718838431
X-GitHub-Login: winterqt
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

Since `optional` acts on a single item as opposed to a list, it would produce a `buildInputs` of `[ [ ... ] ]`. Isn't this invalid?

How does this even build in the first place, if so?
