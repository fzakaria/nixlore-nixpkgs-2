From: "smancill" <smancill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] google-java-format: fix for jdk 16
Date: Thu, 30 Sep 2021 06:11:28 +0000
Message-ID: <139997.rc719086681@nixpkgs.nixlore.dev>
In-Reply-To: <139997.rc719078236@nixpkgs.nixlore.dev>
References: <139997@nixpkgs.nixlore.dev> <139997.rc719078236@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/139997#discussion_r719086681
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

That's probably not right. And those are few, most packages use `$out`:

``` console
$ rg -- '--add-flags.*-jar.*\$out' | wc -l
      76
$ rg -- '--add-flags.*-jar.*\$\{?src' | wc -l
       9
```
