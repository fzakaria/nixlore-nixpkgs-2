From: "critbase" <critbase@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] kotlin-language-server: init at 1.1.1
Date: Tue, 25 May 2021 03:08:36 +0000
Message-ID: <118348.rc638420670@nixpkgs.nixlore.dev>
In-Reply-To: <118348.rc638115172@nixpkgs.nixlore.dev>
References: <118348@nixpkgs.nixlore.dev> <118348.rc638115172@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/118348#discussion_r638420670
X-GitHub-Login: critbase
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

`install` is a bit more verbose than this, but that's not bad. I'll do this too, i like the idea.
