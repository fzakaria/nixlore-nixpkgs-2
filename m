From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] liquibase: add update script
Date: Thu, 06 Jul 2023 23:08:23 +0000
Message-ID: <241960.rc1255009964@nixpkgs.nixlore.dev>
In-Reply-To: <241960.patch.625e2b7fec65@nixpkgs.nixlore.dev>
References: <241960@nixpkgs.nixlore.dev> <241960.patch.625e2b7fec65@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/241960#discussion_r1255009964
X-GitHub-Login: AndersonTorres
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

Any reason why?
