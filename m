From: "stigtsp" <stigtsp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] perlPackages.LaTeXML: patch shebangs to use full path to perl on darwin
Date: Sat, 28 Nov 2020 21:10:31 +0000
Message-ID: <105271.rc532107126@nixpkgs.nixlore.dev>
In-Reply-To: <105271.patch.1211f2b78ef7@nixpkgs.nixlore.dev>
References: <105271@nixpkgs.nixlore.dev> <105271.patch.1211f2b78ef7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/105271#discussion_r532107126
X-GitHub-Login: stigtsp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/perl-packages.nix b/pkgs/top-level/perl-packages.nix
> @@ -10710,14 +10710,17 @@ let
> [...]
> +    propagatedBuildInputs = [ ArchiveZip DBFile FileWhich IOString ImageSize JSONXS LWP ParseRecDescent PodParser TextUnidecode XMLLibXSLT ];
> +    preCheck = ''
> +      rm t/931_epub.t # epub test fails
> +    '';
> +    nativeBuildInputs = stdenv.lib.optional stdenv.isDarwin shortenPerlShebang;
> +    # shebangs need to be patched before executables are copied to $out
> +    preBuild = stdenv.lib.optionalString stdenv.isDarwin ''
> +      patchShebangs bin/

```suggestion
    preBuild = ''
      patchShebangs bin/
    '' + stdenv.lib.optionalString stdenv.isDarwin ''
```
