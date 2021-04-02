From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] kotlin-language-server: init at 1.1.1
Date: Fri, 02 Apr 2021 19:05:08 +0000
Message-ID: <118348.rc606377068@nixpkgs.nixlore.dev>
In-Reply-To: <118348.patch.82af88c108f4@nixpkgs.nixlore.dev>
References: <118348@nixpkgs.nixlore.dev> <118348.patch.82af88c108f4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/118348#discussion_r606377068
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/kotlin-language-server/default.nix b/pkgs/development/tools/kotlin-language-server/default.nix
> @@ -0,0 +1,76 @@
> [...]
> +  buildInputs = [ jdk11 kotlin ];
> +  buildPhase = ''
> +    export GRADLE_USER_HOME=$(mktemp -d);
> +    gradle --no-daemon --offline --init-script ${gradleInit} -Porg.gradle.java.installations.auto-download=false -Dorg.gradle.java.home=${jdk11.home} :server:distZip
> +  '';
> +  installPhase = ''
> +    mkdir $out
> +    ${unzip}/bin/unzip server/build/distributions/server.zip -d $out

```suggestion
    unzip server/build/distributions/server.zip -d $out
```
