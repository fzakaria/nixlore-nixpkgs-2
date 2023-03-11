From: "lilyinstarlight" <lilyinstarlight@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Make substitution include the aarch path
Date: Sat, 11 Mar 2023 14:51:41 +0000
Message-ID: <220337.rc1133094028@nixpkgs.nixlore.dev>
In-Reply-To: <220337.patch.27cbc35640f7@nixpkgs.nixlore.dev>
References: <220337@nixpkgs.nixlore.dev> <220337.patch.27cbc35640f7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/220337#discussion_r1133094028
X-GitHub-Login: lilyinstarlight
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/analysis/codeql/default.nix b/pkgs/development/tools/analysis/codeql/default.nix
> @@ -34,6 +34,7 @@ stdenv.mkDerivation rec {
>  
>      ln -sf $out/codeql/tools/linux64/lib64trace.so $out/codeql/tools/linux64/libtrace.so
>  
> +    sed -i 's%\$CODEQL_DIST/tools/\$CODEQL_PLATFORM/java-aarch64%\${jdk11}%g' $out/codeql/codeql
>      sed -i 's%\$CODEQL_DIST/tools/\$CODEQL_PLATFORM/java%\${jdk11}%g' $out/codeql/codeql

You could probably avoid a `sed` call like this, but it's a minor nit and it'll be fine either way

```suggestion
    sed -i 's%\$CODEQL_DIST/tools/\$CODEQL_PLATFORM/java\(-aarch64\)\?%\${jdk11}%g' $out/codeql/codeql
```
