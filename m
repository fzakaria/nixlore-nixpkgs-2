From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] idris2: Enable --install, bugfixes
Date: Fri, 21 Aug 2020 01:55:54 +0000
Message-ID: <95776.rc474364747@nixpkgs.nixlore.dev>
In-Reply-To: <95776.patch.24d5c73aa81b@nixpkgs.nixlore.dev>
References: <95776@nixpkgs.nixlore.dev> <95776.patch.24d5c73aa81b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/95776#discussion_r474364747
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/idris2/default.nix b/pkgs/development/compilers/idris2/default.nix
> @@ -30,9 +31,41 @@ stdenv.mkDerivation rec {
> [...]
> -  # idris2 needs to find scheme at runtime to compile
> -  postInstall = ''
> -    wrapProgram "$out/bin/idris2" --set CHEZ "${chez}/bin/scheme"
> +  # TODO: Move this into its down derivation, such that this can be changed
> +  #       without having to recompile idris2 every time.
> +  postInstall = let
> +    includedLibs = [ "base" "contrib" "network" "prelude" ];
> +    packagePaths = builtins.map (l: "$out/${name}/" + l) includedLibs;

```suggestion
    name = "${pname}-${version}";
    packagePaths = builtins.map (l: "$out/${name}/${l}") includedLibs;
```
