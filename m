From: "jsoo1" <jsoo1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] liquibase: add update script
Date: Fri, 07 Jul 2023 00:21:27 +0000
Message-ID: <241960.rc1255056541@nixpkgs.nixlore.dev>
In-Reply-To: <241960.rc1255009964@nixpkgs.nixlore.dev>
References: <241960@nixpkgs.nixlore.dev> <241960.rc1255009964@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/241960#discussion_r1255056541
X-GitHub-Login: jsoo1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/database/liquibase/default.nix b/pkgs/development/tools/database/liquibase/default.nix
> @@ -72,13 +75,19 @@ stdenv.mkDerivation rec {
>        chmod +x $out/bin/liquibase
>      '';
>  
> +  passthru.updateScript = gitUpdater {
> +    url = repoUrl;
> +    rev-prefix = "v";
> +    ignoredVersions = "10.10.10|5.0.0|.*-beta.*";

Ah, I think these are for the commercial offering.
