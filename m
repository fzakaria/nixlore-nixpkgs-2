From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] clojure-lsp: migrate to GraalVM
Date: Fri, 05 Feb 2021 03:30:55 +0000
Message-ID: <111864.rc570697039@nixpkgs.nixlore.dev>
In-Reply-To: <111864.rc569915241@nixpkgs.nixlore.dev>
References: <111864@nixpkgs.nixlore.dev> <111864.rc569915241@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/111864#discussion_r570697039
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

Don't know, I don't have a macOS to test.
