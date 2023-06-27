From: "drsk0" <drsk0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Build arbitrary Julia package environments in Nixpkgs
Date: Tue, 27 Jun 2023 15:48:06 +0000
Message-ID: <225513.c1609789616@nixpkgs.nixlore.dev>
In-Reply-To: <225513@nixpkgs.nixlore.dev>
References: <225513@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/225513#issuecomment-1609789616
X-GitHub-Login: drsk0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi @thomasjm ! Thanks for the work on this. I work with julia on my nixos system in a development shell provided by devenv.sh. I execute the following script to patch `gksqt` after installing `Plots` via julia's package manager:
```  scripts.patch-gksqt.exec = 
      let
        libPath = pkgs.lib.makeLibraryPath [
          pkgs.stdenv.cc.cc.lib pkgs.qt5.qtbase pkgs.libGL ];
      in
      ''
        GRDIR=$(julia --project=. -e 'import Pkg; Pkg.add("Plots"); using Plots; println(ENV["GRDIR"])' | awk -F'/src' '{print $1}')
        echo $GRDIR
        export QT_QPA_PLATFORM_PLUGIN_PATH="${pkgs.qt5.qtbase.bin}/lib/qt-${pkgs.qt5.qtbase.version}/plugins"
        ${pkgs.patchelf}/bin/patchelf --set-interpreter \${pkgs.glibc}/lib/ld-linux-x86-64.so.2 --set-rpath "\${libPath}" $GRDIR/bin/gksqt
        ldd $GRDIR/bin/gksqt | grep -q "not found" || echo '../gksqt is patched'
  '';
I hope this can help you.

```
