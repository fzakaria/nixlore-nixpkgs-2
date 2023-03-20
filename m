From: "lilyinstarlight" <lilyinstarlight@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Make substitution include the aarch path
Date: Mon, 20 Mar 2023 19:14:07 +0000
Message-ID: <220337.rc1142575794@nixpkgs.nixlore.dev>
In-Reply-To: <220337.rc1133094028@nixpkgs.nixlore.dev>
References: <220337@nixpkgs.nixlore.dev> <220337.rc1133094028@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/220337#discussion_r1142575794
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

That actually matches both via regex so it doesn't need to replace one and then the other (it's a single pass)

But understood, two sed calls is clear enough so I don't mind much either way
