From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] documentation: add documentation for buildMaven
Date: Mon, 19 Oct 2020 22:18:59 +0000
Message-ID: <100660.rc508095458@nixpkgs.nixlore.dev>
In-Reply-To: <100660@nixpkgs.nixlore.dev>
References: <100660@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/100660#discussion_r508095458
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/languages-frameworks/maven.md b/doc/languages-frameworks/maven.md
> @@ -0,0 +1,351 @@
> [...]
> +    mkdir -p $out/bin
> +    mkdir -p $out/share/java
> +
> +    install -Dm644 target/${pname}-${version}.jar $out/share/java
> +    # create a wrapper that will automatically set the classpath
> +    # this should be the paths from the dependency derivation
> +    makeWrapper ${jre}/bin/java $out/bin/${pname} \
> +          --add-flags "-classpath $out/share/java/${pname}-${version}.jar:${classpath}" \

`classpath` requires the repo to be built before evaluation can continue, but there's no need.

This could be implemented with `find` like
```bash
classpath=$(find ${repository} -name "*.jar" -printf ':%h/%f');
echo ${classpath#:} # remove the starting colon if any
```

It's also nice to set `repository` as a derivation attribute as in
```
stdenv.mkDerivation {
  # ...
  inherit repository;
  installPhase = ''
    # ...
    classpath=$(find $repository -name "*.jar" -printf ':%h/%f');
}
```

It has the side effect of adding a `repository` attribute that's accessible by other expressions and the repl.
