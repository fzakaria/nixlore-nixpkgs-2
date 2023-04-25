From: "partiallyordered" <partiallyordered@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Spotube
Date: Tue, 25 Apr 2023 14:02:27 +0000
Message-ID: <200120.c1521846001@nixpkgs.nixlore.dev>
In-Reply-To: <200120@nixpkgs.nixlore.dev>
References: <200120@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/200120#issuecomment-1521846001
X-GitHub-Login: partiallyordered
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

A work in progress:
```nix
  spotube = pkgs.stdenv.mkDerivation rec {
    version = "2.7.1";
    pname = "spotube";
    description = ''
      Open source Spotify client that doesn't require Premium nor uses Electron! Available for both
      desktop & mobile!
    '';
    buildInputs = with pkgs; [
      glib at-spi2-atk harfbuzz cairo gtk3-x11 gst_all_1.gstreamer gst_all_1.gst-plugins-base
    ];
    nativeBuildInputs = [ pkgs.autoPatchelfHook ];
    src = pkgs.fetchzip {
      url = "https://github.com/KRTirtho/spotube/releases/download/v${version}/spotube-linux-${version}-x86_64.tar.xz";
      sha256 = "0kb2vjfyw8rr1xlha66fw4m3b7vl9lrbkafjg7z6dhpjkyrx7wmm";
      stripRoot = false;
    };
    installPhase = ''
      mkdir -p $out
      cp -R $src $out/bin
    '';
    postFixup = ''
      find $out/bin/lib -type f | \
        xargs -I{} basename {} | \
        xargs -I{} patchelf $out/bin/spotube --add-needed {}
      patchelf $out/bin/spotube --add-rpath '$ORIGIN/lib'
    '';
  };
```
Produces the following output when running the `spotube` binary:
```
[ERROR:flutter/runtime/dart_vm_initializer.cc(41)] Unhandled Exception: MissingPlatformDirectoryException(Unable to get application documents directory)
#0      getApplicationDocumentsDirectory (package:path_provider/path_provider.dart:122)
<asynchronous suspension>
#1      HiveX.initFlutter (package:hive_flutter/src/hive_extensions.dart:12)
<asynchronous suspension>
#2      QueryClient.initialize (package:fl_query/src/core/client.dart:345)
<asynchronous suspension>
#3      main (package:spotube/main.dart:73)
<asynchronous suspension>
```
This might actually be a problem specific to my system configuration. I _think_ it's looking for `XDG_DOCUMENTS_DIR` in environment but I ran out of time to investigate: https://github.com/flutter/packages/blob/746750ecef7852548b038a5ed1a319b7d1d65173/packages/path_provider/path_provider_linux/lib/src/path_provider_linux.dart#L71
