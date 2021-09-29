From: "winterqt" <winterqt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zola: aarch64-darwin support fixup
Date: Wed, 29 Sep 2021 20:21:32 +0000
Message-ID: <139958.rc718855654@nixpkgs.nixlore.dev>
In-Reply-To: <139958.patch.2becca7d444d@nixpkgs.nixlore.dev>
References: <139958@nixpkgs.nixlore.dev> <139958.patch.2becca7d444d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/139958#discussion_r718855654
X-GitHub-Login: winterqt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/zola/default.nix b/pkgs/applications/misc/zola/default.nix
> @@ -32,9 +32,9 @@ rustPlatform.buildRustPackage rec {
>    buildInputs = [
>      openssl
>      oniguruma
> -  ] ++ lib.optional stdenv.isDarwin [
> -    CoreServices
>      libsass
> +  ] ++ lib.optionals stdenv.isDarwin [

We can use `lib.optional` here since it's a single item, but I'm not sure if that's idiomatically correct.
