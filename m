From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] codeql: 2.8.2 -> 2.8.5
Date: Mon, 09 May 2022 14:30:36 +0000
Message-ID: <168571.rc868080195@nixpkgs.nixlore.dev>
In-Reply-To: <168571.patch.96e14fcd702d@nixpkgs.nixlore.dev>
References: <168571@nixpkgs.nixlore.dev> <168571.patch.96e14fcd702d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/168571#discussion_r868080195
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/analysis/codeql/default.nix b/pkgs/development/tools/analysis/codeql/default.nix
> @@ -34,7 +38,14 @@ stdenv.mkDerivation rec {
> [...]
> -    sed -i 's%\$CODEQL_DIST/tools/\$CODEQL_PLATFORM/java%\${jdk11}%g' $out/codeql/codeql
> +    # many of the codeql extractors use CODEQL_DIST + CODEQL_PLATFORM to
> +    # resolve java home, so to be able to create databases, we want to make
> +    # sure that they point somewhere sane/usable since we can not autopatch
> +    # the codeql packaged java dist, but we DO want to patch the extractors
> +    # as well as the builders which are ELF binaries for the most part
> +
> +    rm -rf $out/codeql/tools/linux64/java

If that is a binary we should remove -f.
