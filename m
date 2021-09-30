From: "smancill" <smancill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] google-java-format: fix for jdk 16
Date: Thu, 30 Sep 2021 16:59:01 +0000
Message-ID: <139997.rc719596943@nixpkgs.nixlore.dev>
In-Reply-To: <139997.rc719061663@nixpkgs.nixlore.dev>
References: <139997@nixpkgs.nixlore.dev> <139997.rc719061663@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/139997#discussion_r719596943
X-GitHub-Login: smancill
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

> > This should be indented 4 spaces as is normal in shell scrips.
> 
> That is wrong and only true in pure shell files. In nix files 2 spaces are always used.

Yes, Nix uses 2 spaces for indentation, including multi-line strings, lists, etc.

What's _inside_ the multi-line string is effectively a shell script, and most people switches to 4 spaces to indent the content (plus the 2 spaces of the Nix indentation), again, inside the string.

But anyway, as long it's indented it's fine, be 2, 4 or 8.
