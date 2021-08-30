From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] librsvg: fix cross
Date: Mon, 30 Aug 2021 21:32:28 +0000
Message-ID: <136231.rc698823182@nixpkgs.nixlore.dev>
In-Reply-To: <136231.rc698805119@nixpkgs.nixlore.dev>
References: <136231@nixpkgs.nixlore.dev> <136231.rc698805119@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/136231#discussion_r698823182
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/librsvg/default.nix b/pkgs/development/libraries/librsvg/default.nix
> @@ -31,11 +33,17 @@ stdenv.mkDerivation rec {
> [...]
> +
>    nativeBuildInputs = [
> +    gdk-pixbuf
>      pkg-config
>      rustc
>      cargo
> -    vala
> +    rustPlatform.cargoSetupHook

This sets the linker, but Cargo's default linker, `cc`, works fine for non-cross builds.
