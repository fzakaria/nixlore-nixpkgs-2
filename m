From: "maxammann" <maxammann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Make substitution include the aarch path
Date: Mon, 20 Mar 2023 18:53:16 +0000
Message-ID: <220337.rc1142556482@nixpkgs.nixlore.dev>
In-Reply-To: <220337.rc1133094028@nixpkgs.nixlore.dev>
References: <220337@nixpkgs.nixlore.dev> <220337.rc1133094028@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/220337#discussion_r1142556482
X-GitHub-Login: maxammann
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

I think I prefer the current solution with two seds as it is clear that first the -aarch64 and then the other ocurence needs to be replaced.
