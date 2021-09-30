From: "smancill" <smancill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] google-java-format: fix for jdk 16
Date: Thu, 30 Sep 2021 05:51:52 +0000
Message-ID: <139997.rc719078236@nixpkgs.nixlore.dev>
In-Reply-To: <139997.patch.4725dfecf6e9@nixpkgs.nixlore.dev>
References: <139997@nixpkgs.nixlore.dev> <139997.patch.4725dfecf6e9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/139997#discussion_r719078236
X-GitHub-Login: smancill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/google-java-format/default.nix b/pkgs/development/tools/google-java-format/default.nix
> @@ -17,11 +17,14 @@ stdenv.mkDerivation rec {
> [...]
> -      --add-flags "-jar $out/share/google-java-format/google-java-format.jar"
> +        --argv0 ${pname} \
> +        --add-flags "--add-exports jdk.compiler/com.sun.tools.javac.api=ALL-UNNAMED" \
> +        --add-flags "--add-exports jdk.compiler/com.sun.tools.javac.file=ALL-UNNAMED" \
> +        --add-flags "--add-exports jdk.compiler/com.sun.tools.javac.parser=ALL-UNNAMED" \
> +        --add-flags "--add-exports jdk.compiler/com.sun.tools.javac.tree=ALL-UNNAMED" \
> +        --add-flags "--add-exports jdk.compiler/com.sun.tools.javac.util=ALL-UNNAMED" \
> +        --add-flags "-jar ${src}"

Ah, I didn't mean that you should remove the `install` command. The flag was ok as before `-jar $out/share/google-java-format/google-java-format.jar` with the installed jar. `${src}` is no part of the derivation output. It needs to be installed.
