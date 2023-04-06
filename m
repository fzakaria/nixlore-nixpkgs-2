From: "Et7f3" <Et7f3@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ocamlPackages.buildDunePackage: Drop support for useDune2
Date: Thu, 06 Apr 2023 20:32:12 +0000
Message-ID: <225044.rc1160234218@nixpkgs.nixlore.dev>
In-Reply-To: <225044.patch.15371087f4c4@nixpkgs.nixlore.dev>
References: <225044@nixpkgs.nixlore.dev> <225044.patch.15371087f4c4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/225044#discussion_r1160234218
X-GitHub-Login: Et7f3
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/ocaml/dune.nix b/pkgs/build-support/ocaml/dune.nix
> @@ -39,7 +47,7 @@ stdenv.mkDerivation ({
>  
>    strictDeps = true;
>  
> -} // (builtins.removeAttrs args [ "minimalOCamlVersion"  "duneVersion" ]) // {
> +} // (builtins.removeAttrs args [ "minimalOCamlVersion" "useDune2" "duneVersion" ]) // {

When I replaced `useDune2 = true` with `duneVersion = "2"` it caused a rebuild so I remove so other project that depend on nixpkgs might not need a rebuild.
