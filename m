From: "agilesteel" <agilesteel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] liquibase: include all jars from internal/lib instead of just a few
Date: Mon, 10 Jul 2023 22:52:39 +0000
Message-ID: <242696.rc1258985989@nixpkgs.nixlore.dev>
In-Reply-To: <242696.rc1258982933@nixpkgs.nixlore.dev>
References: <242696@nixpkgs.nixlore.dev> <242696.rc1258982933@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/242696#discussion_r1258985989
X-GitHub-Login: agilesteel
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

The original indentation produced 3 spaces in the run script as opposed to 1.

Before:

```bash
/nix/store/dvad9y3g9sd4kw3l2i1qk5s7dsg6w009-graalvm11-ce-22.3.1/bin/java -cp "$CP" $JAVA_OPTS   liquibase.integration.commandline.LiquibaseCommandLine ${1+"$@"}
```

After:

```bash
/nix/store/dvad9y3g9sd4kw3l2i1qk5s7dsg6w009-graalvm11-ce-22.3.1/bin/java -cp "$CP" $JAVA_OPTS liquibase.integration.commandline.LiquibaseCommandLine ${1+"$@"}
```
