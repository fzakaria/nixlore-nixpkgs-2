From: "vlaci" <vlaci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] IPMIView: 2.17.0 -> 2.18.0
Date: Wed, 09 Dec 2020 10:33:20 +0000
Message-ID: <106428.c741683738@nixpkgs.nixlore.dev>
In-Reply-To: <106428@nixpkgs.nixlore.dev>
References: <106428@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/106428#issuecomment-741683738
X-GitHub-Login: vlaci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So the issue is with the `patchElf` call at https://github.com/NixOS/nixpkgs/blob/2d89106346fdf2801cd0419b7f52c47d1db18212/pkgs/applications/misc/ipmiview/default.nix#L35
I don't know what changed in IPMIView which casues it to fail but have a workaround suggestion:

1.  Remove this and the immediately above calls. This makes the derivation to build but the KVM console functionality is broken.
2. To fix the KVM console via an other method, you can extend the `LD_LIBRARY_PATH` environment variable with the path to `gcc-unwrapped.lib` when `IPMIView is started`. To do that, we need to have a `makeWrapper` call. Fortunately there is an existing `makeWrapper` invocation here: https://github.com/NixOS/nixpkgs/blob/2d89106346fdf2801cd0419b7f52c47d1db18212/pkgs/applications/misc/ipmiview/default.nix#L58-L59
Adding `gcc-unwrapped.lib` after `fontconfig` seems to make KVM console working again.

Here is the complete diff I suggest (click to expand)
```diff
@@ -31,8 +31,6 @@ stdenv.mkDerivation rec {
   ''
     patchelf --set-rpath "${stdenv.lib.makeLibraryPath [ libX11 libXext libXrender libXtst libXi ]}" ./jre/lib/amd64/libawt_xawt.so
     patchelf --set-rpath "${stdenv.lib.makeLibraryPath [ freetype ]}" ./jre/lib/amd64/libfontmanager.so
-    patchelf --set-rpath "${gcc-unwrapped.lib}/lib" ./libiKVM64.so
-    patchelf --set-rpath "${gcc-unwrapped.lib}/lib" ./libiKVM_v11_64.so
     patchelf --set-rpath "${gcc.cc}/lib:$out/jre/lib/amd64/jli" --set-interpreter "$(cat $NIX_CC/nix-support/dynamic-linker)" ./jre/bin/java
     patchelf --set-interpreter "$(cat $NIX_CC/nix-support/dynamic-linker)" ./BMCSecurity/${stunnelBinary}
   '';
@@ -56,7 +54,7 @@ stdenv.mkDerivation rec {
     # WORK_DIR: unfortunately the ikvm related binaries are loaded from
     #           and user configuration is written to files in the CWD
     makeWrapper $out/jre/bin/java $out/bin/IPMIView \
-      --set LD_LIBRARY_PATH "${stdenv.lib.makeLibraryPath [ fontconfig ]}" \
+      --set LD_LIBRARY_PATH "${stdenv.lib.makeLibraryPath [ fontconfig gcc-unwrapped.lib ]}" \
       --prefix PATH : "$out/jre/bin:${iputils}/bin:${psmisc}/bin" \
       --add-flags "-jar $out/IPMIView20.jar" \
       --run 'WORK_DIR=''${XDG_DATA_HOME:-~/.local/share}/ipmiview
```
