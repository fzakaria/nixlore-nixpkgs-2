From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] jenkins: Create the `jenkins-cli` command
Date: Sun, 06 Jun 2021 14:37:53 +0000
Message-ID: <121841.rc646142008@nixpkgs.nixlore.dev>
In-Reply-To: <121841.rc646141285@nixpkgs.nixlore.dev>
References: <121841@nixpkgs.nixlore.dev> <121841.rc646141285@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121841#discussion_r646142008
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

The manual also suggests the directory `$out/share/package-name` for private JARs.
