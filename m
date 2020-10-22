From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] documentation: add documentation for buildMaven
Date: Thu, 22 Oct 2020 13:27:11 +0000
Message-ID: <100660.rc510160214@nixpkgs.nixlore.dev>
In-Reply-To: <100660.r512959737@nixpkgs.nixlore.dev>
References: <100660@nixpkgs.nixlore.dev> <100660.r512959737@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/100660#discussion_r510160214
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/languages-frameworks/maven.md b/doc/languages-frameworks/maven.md
> @@ -0,0 +1,351 @@
> [...]
> +    makeWrapper ${jre}/bin/java $out/bin/${pname} \
> +          --add-flags "-classpath $out/share/java/${pname}-${version}.jar:${classpath}" \
> +          --add-flags "Main"
> +  '';
> +}
> +```
> +
> +### MANIFEST file via Maven Plugin

Is this a necessity to the above? It should be made clear in general, whether sections are targeted towards developers of a `shell.nix` with maven, or casual contributors to Nixpkgs that just want to add a Java program to Nixpkgs, and compile it from source. Hence, I don't understand in what case one should need to "augment" the `pom.xml` file.
