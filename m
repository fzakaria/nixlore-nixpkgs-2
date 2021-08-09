From: "hqurve" <hqurve@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] java-language-server: init at 0.2.38
Date: Mon, 09 Aug 2021 21:12:04 +0000
Message-ID: <131262.rc685524486@nixpkgs.nixlore.dev>
In-Reply-To: <131262.rc685136592@nixpkgs.nixlore.dev>
References: <131262@nixpkgs.nixlore.dev> <131262.rc685136592@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/131262#discussion_r685524486
X-GitHub-Login: hqurve
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/java/java-language-server/default.nix b/pkgs/development/tools/java/java-language-server/default.nix
> @@ -0,0 +1,100 @@
> [...]
> +    name = "java-language-server-${version}-maven-deps";
> +    inherit src;
> +    buildInputs = [ maven ];
> +
> +    buildPhase = ''
> +      runHook preBuild
> +
> +      mvn package -Dmaven.repo.local=$out/.m2 -DskipTests

I ran the tests and I believe all of the errors were caused by a module not being exported
```
java.lang.IllegalAccessError: superclass access check failed: class org.javacs.ReusableCompiler$ReusableContext (in unnamed module @0xb6a0f7) cannot access class com.sun.tools.javac.
util.Context (in module jdk.compiler) because module jdk.compiler does not export com.sun.tools.javac.util to unnamed module @0xb6a0f7
```
I believe this problem could be mitigated by adding
```
<arg>--add-exports</arg>
<arg>jdk.compiler/com.sun.tools.javac.util=ALL-UNNAMED</arg>
```
to each of the dependency compilerArgs in `pom.xml` but ... ill wait to see what you say
