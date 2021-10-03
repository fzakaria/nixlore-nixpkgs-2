From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/15] keycloak: add support for plugins
Date: Sun, 03 Oct 2021 20:03:20 +0000
Message-ID: <140406.rc720879628@nixpkgs.nixlore.dev>
In-Reply-To: <140406.patch.8e317c16309c@nixpkgs.nixlore.dev>
References: <140406@nixpkgs.nixlore.dev> <140406.patch.8e317c16309c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/140406#discussion_r720879628
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/java-modules/maven-fod.nix b/pkgs/development/java-modules/maven-fod.nix
> @@ -0,0 +1,59 @@
> [...]
> +  '';
> +
> +  buildPhase = ''
> +    runHook preBuild
> +
> +    mvnDeps=$(cp -dpR ${fetchedMavenDeps}/.m2 ./ && chmod +w -R .m2 && pwd)
> +    mvnDepArg="-Dmaven.repo.local=$mvnDeps/.m2"
> +    mvn package --offline "$mvnDepArg" -P desktop,all-platforms

```suggestion
    mvn package --offline "-Dmaven.repo.local=$mvnDeps/.m2" -P desktop,all-platforms
```
