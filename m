From: "futile" <futile@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] kotlin-language-server: init at 1.1.1
Date: Mon, 24 May 2021 16:44:58 +0000
Message-ID: <118348.rc638115172@nixpkgs.nixlore.dev>
In-Reply-To: <118348.patch.82af88c108f4@nixpkgs.nixlore.dev>
References: <118348@nixpkgs.nixlore.dev> <118348.patch.82af88c108f4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/118348#discussion_r638115172
X-GitHub-Login: futile
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/kotlin-language-server/default.nix b/pkgs/development/tools/kotlin-language-server/default.nix
> @@ -0,0 +1,77 @@
> [...]
> +    export GRADLE_USER_HOME=$(mktemp -d);
> +    gradle --no-daemon --offline --init-script ${gradleInit} -Porg.gradle.java.installations.auto-download=false -Dorg.gradle.java.home=${jdk11.home} :server:distZip
> +  '';
> +
> +  installPhase = ''
> +    mkdir $out
> +    unzip server/build/distributions/server.zip -d $out
> +    mv $out/server/* $out

Just wondering, might it be necessary here to adjust permissions on files using something like `install`? Or do these already have correct permissions for some reason?
