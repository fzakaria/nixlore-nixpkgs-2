From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] google-java-format: fix for jdk 16
Date: Thu, 30 Sep 2021 16:40:38 +0000
Message-ID: <139997.rc719582491@nixpkgs.nixlore.dev>
In-Reply-To: <139997.rc719061663@nixpkgs.nixlore.dev>
References: <139997@nixpkgs.nixlore.dev> <139997.rc719061663@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/139997#discussion_r719582491
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/google-java-format/default.nix b/pkgs/development/tools/google-java-format/default.nix
> @@ -21,7 +21,12 @@ stdenv.mkDerivation rec {
> [...]
>      makeWrapper ${jre}/bin/java $out/bin/google-java-format \
> -      --add-flags "-jar $out/share/google-java-format/google-java-format.jar"
> +    --add-flags "--add-exports jdk.compiler/com.sun.tools.javac.api=ALL-UNNAMED \
> +    --add-exports jdk.compiler/com.sun.tools.javac.file=ALL-UNNAMED \
> +    --add-exports jdk.compiler/com.sun.tools.javac.parser=ALL-UNNAMED \
> +    --add-exports jdk.compiler/com.sun.tools.javac.tree=ALL-UNNAMED \
> +    --add-exports jdk.compiler/com.sun.tools.javac.util=ALL-UNNAMED \
> +    -jar $out/share/google-java-format/google-java-format.jar"

> This should be indented 4 spaces as is normal in shell scrips.

That is wrong and only true in pure shell files. In nix files 2 spaces are always used.
