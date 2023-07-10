From: "agilesteel" <agilesteel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] liquibase: include all jars from internal/lib instead of just a few
Date: Mon, 10 Jul 2023 22:50:39 +0000
Message-ID: <242696.rc1258984894@nixpkgs.nixlore.dev>
In-Reply-To: <242696.rc1258982473@nixpkgs.nixlore.dev>
References: <242696@nixpkgs.nixlore.dev> <242696.rc1258982473@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/242696#discussion_r1258984894
X-GitHub-Login: agilesteel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/database/liquibase/default.nix b/pkgs/development/tools/database/liquibase/default.nix
> @@ -48,7 +48,10 @@ stdenv.mkDerivation rec {
>      in
>      ''
>        mkdir -p $out
> -      mv ./{lib,licenses,internal/lib/liquibase-core.jar,internal/lib/postgresql.jar,internal/lib/picocli.jar} $out/
> +      mv ./{lib,licenses} $out/
> +
> +      mkdir -p $out/internal/lib
> +      mv ./internal/lib/*.jar $out/internal/lib/

I tried to keep it as close to the original code as possible. There are only jars in that directory anyways. I could change it though if you think it's better. I don't mind.
