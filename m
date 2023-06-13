From: "ptliu-awake" <ptliu-awake@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] liquibase: 4.9.0 -> 4.17.2
Date: Tue, 13 Jun 2023 20:21:51 +0000
Message-ID: <237600.rc1228655777@nixpkgs.nixlore.dev>
In-Reply-To: <237600.patch.efc6dbd2d7d7@nixpkgs.nixlore.dev>
References: <237600@nixpkgs.nixlore.dev> <237600.patch.efc6dbd2d7d7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/237600#discussion_r1228655777
X-GitHub-Login: ptliu-awake
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/database/liquibase/default.nix b/pkgs/development/tools/database/liquibase/default.nix
> @@ -61,8 +61,9 @@ stdenv.mkDerivation rec {
>        cat > $out/bin/liquibase <<EOF
>        #!/usr/bin/env bash
>        # taken from the executable script in the source
> -      CP="$out/liquibase.jar"
> +      CP="$out/liquibase-core.jar"

can probably start with `$CP=""`, since the `addJars` command below will add `postgresql.jar`, `liquibase-core.jar`, and `picocli.jar`
