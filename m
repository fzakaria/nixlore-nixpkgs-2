From: "jsoo1" <jsoo1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] liquibase: include all jars from internal/lib instead of just a few
Date: Mon, 10 Jul 2023 22:47:26 +0000
Message-ID: <242696.rc1258982933@nixpkgs.nixlore.dev>
In-Reply-To: <242696.patch.86115ca9db03@nixpkgs.nixlore.dev>
References: <242696@nixpkgs.nixlore.dev> <242696.patch.86115ca9db03@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/242696#discussion_r1258982933
X-GitHub-Login: jsoo1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/database/liquibase/default.nix b/pkgs/development/tools/database/liquibase/default.nix
> @@ -63,12 +66,12 @@ stdenv.mkDerivation rec {
> [...]
> +      ${addJars "$out/internal/lib"}
>        ${addJars "$out/lib"}
>        ${addJars "$out"}
>        ${lib.concatStringsSep "\n" (map (p: addJars "${p}/share/java") extraJars)}
> -
>        ${lib.getBin jre}/bin/java -cp "\$CP" \$JAVA_OPTS \
> -        liquibase.integration.commandline.LiquibaseCommandLine \''${1+"\$@"}
> +      liquibase.integration.commandline.LiquibaseCommandLine \''${1+"\$@"}

@ptliu-awake Is this the correct invocation?
