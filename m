From: "vbgl" <vbgl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ocamlPackages.buildDunePackage: Drop support for useDune2
Date: Tue, 18 Apr 2023 06:16:37 +0000
Message-ID: <225044.rc1169541738@nixpkgs.nixlore.dev>
In-Reply-To: <225044.patch.15371087f4c4@nixpkgs.nixlore.dev>
References: <225044@nixpkgs.nixlore.dev> <225044.patch.15371087f4c4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/225044#discussion_r1169541738
X-GitHub-Login: vbgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/ocaml/dune.nix b/pkgs/build-support/ocaml/dune.nix
> @@ -39,12 +47,14 @@ stdenv.mkDerivation ({
> [...]
> -} // (builtins.removeAttrs args [ "minimalOCamlVersion"  "duneVersion" ]) // {
> +} // (builtins.removeAttrs args [ "minimalOCamlVersion" "useDune2" "duneVersion" ]) // {
>  
>    name = "ocaml${ocaml.version}-${pname}-${version}";
>  
>    nativeBuildInputs = [ ocaml Dune findlib ] ++ nativeBuildInputs;
>  
> +  passthru = args.passthru or {} // lib.optionalAttrs (args.useDune2 or false) { inherit (args) useDune2; };

Please let’s get rid of `useDune2`.
