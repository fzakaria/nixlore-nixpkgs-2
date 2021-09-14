From: "ericdallo" <ericdallo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] clojure-lsp: Add updateScript + bump
Date: Tue, 14 Sep 2021 14:29:01 +0000
Message-ID: <137832.rc708330141@nixpkgs.nixlore.dev>
In-Reply-To: <137832.patch.ff7905256c42@nixpkgs.nixlore.dev>
References: <137832@nixpkgs.nixlore.dev> <137832.patch.ff7905256c42@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/137832#discussion_r708330141
X-GitHub-Login: ericdallo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/misc/clojure-lsp/default.nix b/pkgs/development/tools/misc/clojure-lsp/default.nix
> @@ -49,6 +50,27 @@ stdenv.mkDerivation rec {
> [...]
> +    curl -o clojure-lsp.jar -sL https://github.com/clojure-lsp/clojure-lsp/releases/download/$latest_version/clojure-lsp.jar
> +    new_jar_hash=$(nix-hash --flat --type sha256 clojure-lsp.jar | sed -re 's|[+]|\\&|g')
> +
> +    rm -f clojure-lsp.jar
> +
> +    nixFile=$(nix-instantiate --eval --strict -A "clojure-lsp.meta.position" | sed -re 's/^"(.*):[0-9]+"$/\1/')
> +
> +    sed -i "$nixFile" -re "s|\"$old_jar_hash\"|\"$new_jar_hash\"|"

This is necessary to bump the `jar` checksum
