From: "fzakaria" <fzakaria@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] documentation: add documentation for buildMaven
Date: Mon, 19 Oct 2020 22:51:44 +0000
Message-ID: <100660.rc508107781@nixpkgs.nixlore.dev>
In-Reply-To: <100660.rc508095458@nixpkgs.nixlore.dev>
References: <100660@nixpkgs.nixlore.dev> <100660.rc508095458@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/100660#discussion_r508107781
X-GitHub-Login: fzakaria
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

Resolved! thanks for the snippet as my bash sucks.
