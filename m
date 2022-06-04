From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] treewide: set `sourceProvenance` for packages containing downloaded jars
Date: Sat, 04 Jun 2022 19:18:36 +0000
Message-ID: <176278.rc889606600@nixpkgs.nixlore.dev>
In-Reply-To: <176278.patch.c9c3b19634f3@nixpkgs.nixlore.dev>
References: <176278@nixpkgs.nixlore.dev> <176278.patch.c9c3b19634f3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/176278#discussion_r889606600
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/java-modules/m2install.nix b/pkgs/development/java-modules/m2install.nix
> @@ -1,5 +1,12 @@
> [...]
> +{ lib, stdenv, fetchurl }:
> +{ version
> +, artifactId
> +, groupId
> +, sha512
> +, type ? "jar"
> +, suffix ? ""
> +, sourceProvenance ? (if type == "jar" then [ lib.sourceTypes.binaryBytecode ] else [])

I didn't double check if this is right.
