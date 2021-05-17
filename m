From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libical: fix darwin build
Date: Mon, 17 May 2021 00:44:06 +0000
Message-ID: <123286.rc633164668@nixpkgs.nixlore.dev>
In-Reply-To: <123286.patch.eb401e85209d@nixpkgs.nixlore.dev>
References: <123286@nixpkgs.nixlore.dev> <123286.patch.eb401e85209d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/123286#discussion_r633164668
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libical/default.nix b/pkgs/development/libraries/libical/default.nix
> @@ -80,6 +83,13 @@ stdenv.mkDerivation rec {
> [...]
>    enableParallelChecking = false;
> +  preInstallCheck = lib.optionalString stdenv.isDarwin ''
> +    for testexe in $(find ./src/test -maxdepth 1 -type f -executable); do
> +      for lib in $(cd lib && ls *.3.dylib); do
> +        install_name_tool -change $lib $out/lib/$lib $testexe
> +      done
> +    done
> +  '';

for some reason, this is causing a mass rebuild, I'm assuming it's because it went from `null` -> `""`.
```suggestion
  preInstallCheck = if stdenv.isDarwin then ''
    for testexe in $(find ./src/test -maxdepth 1 -type f -executable); do
      for lib in $(cd lib && ls *.3.dylib); do
        install_name_tool -change $lib $out/lib/$lib $testexe
      done
    done
  '' else null;
```
