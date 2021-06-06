From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] jenkins: Create the `jenkins-cli` command
Date: Sun, 06 Jun 2021 14:32:33 +0000
Message-ID: <121841.rc646141285@nixpkgs.nixlore.dev>
In-Reply-To: <121841.patch.6f6c649ec606@nixpkgs.nixlore.dev>
References: <121841@nixpkgs.nixlore.dev> <121841.patch.6f6c649ec606@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121841#discussion_r646141285
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/continuous-integration/jenkins/default.nix b/pkgs/development/tools/continuous-integration/jenkins/default.nix
> @@ -10,9 +10,19 @@ stdenv.mkDerivation rec {
> [...]
> -    mkdir -p "$out/webapps"
> +    mkdir -p "$out/bin" "$out/webapps"
> +
>      cp "$src" "$out/webapps/jenkins.war"
> +
> +    # Create the `jenkins-cli` command.
> +    ${openjdk}/bin/jar -xf "$src" WEB-INF/lib/cli-${version}.jar \
> +      && mv WEB-INF/lib/cli-${version}.jar "$out/bin/jenkins-cli.jar"

Maybe put the jenkins-cli.jar file in `$out/share/java`? From the [nixpkgs manual](https://nixos.org/manual/nixpkgs/stable/):
```
JAR files that are intended to be used by other packages should be installed in $out/share/java. JDKs have a stdenv setup hook that add any JARs in the share/java directories of the build inputs to the CLASSPATH environment variable.
```

I'm not sure who else will be needing this .jar, but it sure feels odd to have it in `$out/bin`.
