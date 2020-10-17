From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] documentation: add documentation for buildMaven
Date: Sat, 17 Oct 2020 08:19:05 +0000
Message-ID: <100660.rc506880826@nixpkgs.nixlore.dev>
In-Reply-To: <100660.r510968163@nixpkgs.nixlore.dev>
References: <100660@nixpkgs.nixlore.dev> <100660.r510968163@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/100660#discussion_r506880826
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/languages-frameworks/maven.md b/doc/languages-frameworks/maven.md
> @@ -0,0 +1,298 @@
> [...]
> +  buildPhase = ''
> +    echo "Using repository ${repository}"
> +    mvn --offline -Dmaven.repo.local=${repository} package;
> +  '';
> +
> +  installPhase = ''
> +    mkdir $out/share/java
> +    cp target/${pname}-${version}.jar $out/share/java

```suggestion
    install -Dm644 target/${pname}-${version}.jar $out/share/java
```
