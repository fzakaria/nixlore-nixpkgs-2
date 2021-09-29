From: "0x4A6F" <0x4A6F@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zola: aarch64-darwin support fixup
Date: Wed, 29 Sep 2021 20:46:19 +0000
Message-ID: <139958.rc718872096@nixpkgs.nixlore.dev>
In-Reply-To: <139958.rc718855654@nixpkgs.nixlore.dev>
References: <139958@nixpkgs.nixlore.dev> <139958.rc718855654@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/139958#discussion_r718872096
X-GitHub-Login: 0x4A6F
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

In my opinion using `lib.optionals` unconditionally is easier, than having a mixture consisting of `lib.optional` and `lib.optionals` in different incarnations (e.g. `pkgs/development/libraries/gstreamer/base/default.nix`).
