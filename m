From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] clojure-lsp: migrate to GraalVM
Date: Thu, 04 Feb 2021 03:10:07 +0000
Message-ID: <111864.rc569915241@nixpkgs.nixlore.dev>
In-Reply-To: <111864.patch.2c3ad4ef9c57@nixpkgs.nixlore.dev>
References: <111864@nixpkgs.nixlore.dev> <111864.patch.2c3ad4ef9c57@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/111864#discussion_r569915241
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/misc/clojure-lsp/default.nix b/pkgs/development/tools/misc/clojure-lsp/default.nix
> @@ -1,31 +1,63 @@
> [...]
>  
> -  buildInputs = [ makeWrapper ];
> +  buildInputs = [ graalvm11-ce ];
> +
> +  buildPhase = with lib; ''
> +    args=("-jar" "${src}"
> +          "-H:Name=clojure-lsp"
> +          ${optionalString stdenv.isDarwin ''"-H:-CheckToolchain"''}

Didn't test, just copied it from `babashka` derivation.
