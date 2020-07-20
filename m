From: "davidak" <davidak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: fetchurl: output not reproducible
Date: Mon, 20 Jul 2020 08:24:57 +0000
Message-ID: <93518@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/93518
X-GitHub-Login: davidak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have this data installed

```
[davidak@gaming:~]$ tree /nix/store/3xhqg2pw8xfvv1k1sbgagr97aasbab7g-Agave-Regular.ttf
/nix/store/3xhqg2pw8xfvv1k1sbgagr97aasbab7g-Agave-Regular.ttf
└── share
    └── fonts
        └── truetype
            └── Agave-Regular.ttf
```
now i change the fetchurl postFetch:

```
{ pkgs, lib, stdenv, fetchurl }:

stdenv.mkDerivation rec {
  pname = "agave";
  version = "16";

  src = fetchurl {
    url = "https://github.com/agarick/agave/releases/download/v${version}/Agave-Regular.ttf";
    downloadToTemp = true;
    recursiveHash = true;
    sha256 = "108jvcijnx06v1jzhnb28ql9nvmwqd83309834wcd4aii6bgf9ka";
    postFetch = ''
      install -D $downloadedFile $out/Agave-Regular.ttf
    '';
  };

  dontUnpack = true;
  dontConfigure = true;
  dontBuild = true;
  doCheck = false;
  dontFixup = true;
  #dontInstall = true;

  installPhase = ''
    runHook preInstall

    echo $src
    echo $out

    echo ------

    ls -la $src/share

    #install -D -t $out/ $src/*

    mkdir -p $out/share/fonts/truetype/
    cp $src/Agave-Regular.ttf $out/share/fonts/truetype/

    runHook postInstall
  '';



  meta = with lib; {
    description = "truetype monospaced typeface designed for X environments";
    homepage = "https://b.agaric.net/page/agave";
    license = licenses.mit;
    maintainers = with maintainers; [ dtzWill ];
    platforms = platforms.all;
  };
}
```

but the output of fetchurl has still the same hash and data is not changed... leading to 10 hours of debugging

```
...
building '/nix/store/y15ssw50vdb6wjcsags48zhmdy466yyd-agave-16.drv'...
patching sources
installing
/nix/store/3xhqg2pw8xfvv1k1sbgagr97aasbab7g-Agave-Regular.ttf
/nix/store/64c2gxl6fc3b1f46i60isvrdrx0pjp6s-agave-16
------
total 12
dr-xr-xr-x 3 nobody nogroup 4096 Jan  1  1970 .
dr-xr-xr-x 3 nobody nogroup 4096 Jan  1  1970 ..
dr-xr-xr-x 3 nobody nogroup 4096 Jan  1  1970 fonts
cp: cannot stat '/nix/store/3xhqg2pw8xfvv1k1sbgagr97aasbab7g-Agave-Regular.ttf/Agave-Regular.ttf': No such file or directory
builder for '/nix/store/y15ssw50vdb6wjcsags48zhmdy466yyd-agave-16.drv' failed with exit code 1
error: build of '/nix/store/y15ssw50vdb6wjcsags48zhmdy466yyd-agave-16.drv' failed
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/93518
