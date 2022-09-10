From: "MrTarantoga" <MrTarantoga@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] quarto: init at 1.1.189
Date: Sat, 10 Sep 2022 21:40:14 +0000
Message-ID: <186697.c1242808650@nixpkgs.nixlore.dev>
In-Reply-To: <186697@nixpkgs.nixlore.dev>
References: <186697@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/186697#issuecomment-1242808650
X-GitHub-Login: MrTarantoga
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Did you already try to use buildFHSUserEnvBubblewrap ?

Yes, but that solved none of the problems.

Now it is able to find the python and R environments, but it can also not find the packages for jupyter.

During the experiments, I became more and more convinced that quarto can only be used as a subpackage and that special environments are required for this. Maybe it would be a better idea to let it live as a part of a rstudio installation.
```
{ stdenv
, python3Packages
, nodePackages
, buildFHSUserEnv
, lib
, pandoc
, esbuild
, deno
, fetchurl
, makeWrapper
, R
}:

let
  quarto = stdenv.mkDerivation rec {
    pname = "quarto";
    version = "1.0.38";

    src = fetchurl {
      url = "https://github.com/quarto-dev/quarto-cli/releases/download/v${version}/quarto-${version}-linux-amd64.tar.gz";
      sha256 = "sha256-bqEGRX6ihyrgmIxqkV9jr/2QfWM5LWnsjoGpTqK9qOc=";
    };

    buildInputs = [
        pandoc
        deno
        esbuild
    ];

    nativeBuildInputs = [
      makeWrapper
    ];

    patches = [
        ./fix-deno-path.patch
    ];

    installPhase = ''
        runHook preInstall

        mkdir -p $out/bin
        mkdir -p $out/share

        rm bin/tools/deno
        rm bin/tools/pandoc
        rm bin/tools/esbuild

        mv bin/* $out/bin
        mv share/* $out/share

        runHook preInstall
    '';
    
    dontPatchELF = true;
  };

in buildFHSUserEnv {
  name = quarto.pname;

  targetPkgs = pkgs: [
      deno
      python3Packages.jupyter
      nodePackages.sass
      quarto
      R
      pandoc
  ];

  runScript = "quarto";

  meta = with lib; {
    description = "Open-source scientific and technical publishing system built on Pandoc. ";
    longDescription = ''
        Quarto is an open-source scientific and technical publishing system built on Pandoc.
        Quarto documents are authored using markdown, an easy to write plain text format.
    '';
    homepage = "https://quarto.org/";
    changelog = "https://github.com/quarto-dev/quarto-cli/releases/tag/v${version}";
    license = licenses.gpl2Plus;
    maintainers = with lib.maintainers; [ mrtarantoga ];
    platforms = [ "x86_64-linux" ];
    sourceProvenance = with sourceTypes; [ binaryNativeCode binaryBytecode ];
  };
}
```
