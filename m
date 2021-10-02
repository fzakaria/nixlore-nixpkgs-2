From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] babashka: reduce closure size
Date: Sat, 02 Oct 2021 13:31:44 +0000
Message-ID: <140276.rc720680212@nixpkgs.nixlore.dev>
In-Reply-To: <140276.patch.4371606e9c05@nixpkgs.nixlore.dev>
References: <140276@nixpkgs.nixlore.dev> <140276.patch.4371606e9c05@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/140276#discussion_r720680212
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/clojure/babashka.nix b/pkgs/development/interpreters/clojure/babashka.nix
> @@ -23,6 +23,9 @@ stdenv.mkDerivation rec {
>  
>      # https://github.com/babashka/babashka/blob/v0.6.1/script/compile#L41-L52
>      args=("-jar" "$BABASHKA_JAR"
> +          # Reduce closure size by linking using glibc directly
> +          # instead of using GraalVM copies
> +          "-H:CLibraryPath=${glibc}/lib"

Maybe a better a approach here would be to modify the `graalvm-ce` derivation to have a `dev` output and put those glibc libraries there instead. This would make it easier on the future if some new libraries were added to GraalVM.
