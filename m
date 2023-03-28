From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] abcl: explicit update script + makeWrapper
Date: Tue, 28 Mar 2023 15:16:54 +0000
Message-ID: <223317.rc1150785442@nixpkgs.nixlore.dev>
In-Reply-To: <223317.rc1150784828@nixpkgs.nixlore.dev>
References: <223317@nixpkgs.nixlore.dev> <223317.rc1150784828@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/223317#discussion_r1150785442
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/abcl/default.nix b/pkgs/development/compilers/abcl/default.nix
> @@ -15,29 +17,42 @@ stdenv.mkDerivation rec {
> [...]
> -      (lib.versionAtLeast jre.version "17")
> -      "--add-opens=java.base/java.util.jar=ALL-UNNAMED";
> +
> +  javaWrapperArgs =
> +    []
> +    ++ (lib.optional (lib.versionAtLeast jre.version "17") [
> +      ""
> +    ]);

Also, this does not seen to be used anywhere (the previous `javaOpts` was used during the `installPhase`).
