From: "pschyska" <pschyska@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: JetBrains JDK does not support JCEF
Date: Fri, 18 Feb 2022 15:10:53 +0000
Message-ID: <160468.c1044677552@nixpkgs.nixlore.dev>
In-Reply-To: <160468@nixpkgs.nixlore.dev>
References: <160468@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/160468#issuecomment-1044677552
X-GitHub-Login: pschyska
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I tried to build JBR with JCEF multiple times, but got stuck providing the JCEF binaries in the required format. There doesn't seem to be any documentation on how to get them, and jetbrains gets them from somewhere within their infra IIRC. I wasn't able to reproduce them with their JCEF fork repo.
For the time being, I'm using a patched binary from them:
```nix
{ self, sources, ... }:
let inherit (self) lib;
in { stdenv, zlib, xorg, freetype, alsa-lib, atk, at-spi2-atk, at-spi2-core, cups, dbus
, expat, fontconfig, glib, libdrm, libxkbcommon, mesa, nspr, nss, libglvnd, libudev
, setJavaClassPath }:
let
  result = stdenv.mkDerivation {
    pname = "p-jetbrains-jdk-bin";
    inherit (sources.p-jetbrains-jdk-bin) version src;

    dontStrip = true; # See: https://github.com/NixOS/patchelf/issues/10
    postFixup = ''
      rpath="$out/lib/jli:$out/lib/server:$out/lib:${
        lib.makeLibraryPath [
          zlib
          xorg.libX11
          xorg.libXext
          xorg.libXtst
          xorg.libXi
          xorg.libXrender
          freetype
          alsa-lib

          atk
          at-spi2-atk
          at-spi2-core
          cups
          dbus
          expat
          fontconfig
          glib
          libdrm
          libxkbcommon
          mesa
          nspr
          nss
          stdenv.cc.cc.lib
          xorg.libxcb
          xorg.libXcomposite
          xorg.libXcursor
          xorg.libXdamage
          xorg.libXfixes
          xorg.libXrandr
          xorg.libxshmfence
          xorg.libXxf86vm
          # runtime?
          libglvnd
          libudev
          mesa.drivers
        ]
      }"

      for f in $(find $out -name "*.so") $(find $out -type f -perm -0100); do
        patchelf --interpreter "$(cat $NIX_CC/nix-support/dynamic-linker)" "$f" || true
        patchelf --set-rpath   "$rpath"                                    "$f" || true
      done

      for f in $(find $out -name "*.so") $(find $out -type f -perm -0100); do
        if ldd "$f" | fgrep 'not found'; then echo "in file $f"; fi
      done
    '';

    installPhase = ''
      mv ../$sourceRoot $out

      mkdir -p $out/nix-support
      printWords ${setJavaClassPath} > $out/nix-support/propagated-build-inputs

      # Set JAVA_HOME automatically.
      cat <<EOF >> $out/nix-support/setup-hook
      if [ -z "\''${JAVA_HOME-}" ]; then export JAVA_HOME=$out; fi
      EOF
    '';

    passthru.jre = result;
    passthru.home = result;
    meta = with lib; { platforms = [ "x86_64-linux" ]; };
  };
in result

```
where sources is
```nix
{
  sources = {
    p-jetbrains-jdk-bin = {
      pname = "p-jetbrains-jdk-bin";
      version = "17_0_2-linux-x64-b315.1";
      src = fetchurl {
        url = "https://cache-redirector.jetbrains.com/intellij-jbr/jbr_jcef-17_0_2-linux-x64-b315.1.tar.gz";
        sha256 = "sha256-ImnQgErO3f7lNVHSSCKaPAD3RMsK2jmdA6VWX2WI2qA=";
      };
    };
  };
}
```
This is using jbr 17.0.2 though. You can check for releases of it at https://github.com/JetBrains/JetBrainsRuntime/releases. It should be easy to adapt this to jbr 11.x.

With the following overlay:
```nix
final: prev: {
  jetbrains = prev.jetbrains // { jdk = final.p-jetbrains-jdk-bin; };
}
```
You can use it with jetbrains editors (I'm only using idea-ultimate, YMMV with other products).

Note that JetBrains wasn't prepared for the "suprising" deprecation of illegal reflection access in Java 17, which requires untold amounts of --add-opens. Not sure if all are still necessary, and if some are missing which I didn't notice because I never used a particular feature. Good luck 🙂

This overlay also adds some runtime deps that were missing, python3 is required these days for "restarter". For example when clearing caches, you wouldn't get the button "clear & restart" but "clear & exit", but it's not really important AFAICS. wrapGAppsHook made some GTK warnings go away. `ide.ui.scale` is obviously a personal choice. The binary JBR differs quite a lot from the nixpkgs version. The latter does a normal jdk build, but with jetbrains sources. The jetbrains build (which is driven by - let's say interesting - shell scripts that comingle configuring, building, patching and modifying the resulting archives in place) behaves differently beyond JCEF availability. In particular, they try to do automatic DPI scaling and their heuristics catastrophically failed on my system.
```nix
{ self, sources, ... }:
let inherit (self) lib;
in { jetbrains, makeWrapper, wrapGAppsHook, glib, libXcursor, python3 }:
(jetbrains.idea-ultimate.override {
  # defaults as of 2021.2.3
  # -Xmx750m
  # -Xms128m
  # -XX:ReservedCodeCacheSize=512m
  # -XX:+UseG1GC
  # -XX:SoftRefLRUPolicyMSPerMB=50
  # -XX:CICompilerCount=2
  # -XX:+HeapDumpOnOutOfMemoryError
  # -XX:-OmitStackTraceInFastThrow
  # -ea
  # -Dsun.io.useCanonCaches=false
  # -Djdk.http.auth.tunneling.disabledSchemes=""
  # -Djdk.attach.allowAttachSelf=true
  # -Djdk.module.illegalAccess.silent=true
  # -Dkotlinx.coroutines.debug=off
  # -Dsun.tools.attach.tmp.only=true
  vmopts = ''
    -Xms64m
    -Xmx12g
    -XX:ReservedCodeCacheSize=512m
    -XX:+UseZGC
    -XX:+UseTransparentHugePages
    -XX:+AlwaysPreTouch
    -XX:ZUncommitDelay=150
    -Dnosplash=true
    --add-opens=java.base/java.lang=ALL-UNNAMED
    --add-opens=java.base/java.text=ALL-UNNAMED
    --add-opens=java.base/java.util=ALL-UNNAMED
    --add-opens=java.base/jdk.internal.vm=ALL-UNNAMED
    --add-opens=java.base/sun.nio.ch=ALL-UNNAMED
    --add-opens=java.desktop/com.apple.eawt=ALL-UNNAMED
    --add-opens=java.desktop/com.apple.eawt.event=ALL-UNNAMED
    --add-opens=java.desktop/com.apple.laf=ALL-UNNAMED
    --add-opens=java.desktop/java.awt=ALL-UNNAMED
    --add-opens=java.desktop/java.awt.event=ALL-UNNAMED
    --add-opens=java.desktop/java.awt.peer=ALL-UNNAMED
    --add-opens=java.desktop/javax.swing=ALL-UNNAMED
    --add-opens=java.desktop/javax.swing.plaf.basic=ALL-UNNAMED
    --add-opens=java.desktop/javax.swing.text.html=ALL-UNNAMED
    --add-opens=java.desktop/sun.awt=ALL-UNNAMED
    --add-opens=java.desktop/sun.awt.datatransfer=ALL-UNNAMED
    --add-opens=java.desktop/sun.awt.image=ALL-UNNAMED
    --add-opens=java.desktop/sun.awt.windows=ALL-UNNAMED
    --add-opens=java.desktop/sun.awt.X11=ALL-UNNAMED
    --add-opens=java.desktop/sun.font=ALL-UNNAMED
    --add-opens=java.desktop/sun.java2d=ALL-UNNAMED
    --add-opens=java.desktop/sun.swing=ALL-UNNAMED
    --add-opens=jdk.attach/sun.tools.attach=ALL-UNNAMED
    --add-opens=jdk.internal.jvmstat/sun.jvmstat.monitor=ALL-UNNAMED
    --add-opens=jdk.jdi/com.sun.tools.jdi=ALL-UNNAMED
    --add-opens=jdk.jdi/com.sun.tools.jdi=ALL-UNNAMED'

    -XX:SoftRefLRUPolicyMSPerMB=50
    -XX:+HeapDumpOnOutOfMemoryError
    -XX:-OmitStackTraceInFastThrow
    -ea
    -Dsun.io.useCanonCaches=false
    -Djdk.http.auth.tunneling.disabledSchemes=""
    -Djdk.attach.allowAttachSelf=true
    -Djdk.module.illegalAccess.silent=true
    -Dkotlinx.coroutines.debug=off
    -Dsun.tools.attach.tmp.only=true

    # https://intellij-support.jetbrains.com/hc/en-us/articles/360007994999-HiDPI-configuration
    # only consider user scale
    -Dsun.java2d.uiScale.enabled=false
    -Dide.ui.scale=1.4
  '';
}).overrideAttrs (super: rec {
  name = "p-idea-ultimate-${version}";

  inherit (sources.p-idea-ultimate) version src;

  nativeBuildInputs = [ makeWrapper wrapGAppsHook ];
  postFixup = ''
    for f in $(find $out -type f -perm -0100); do
      wrapProgram "$f" \
        --prefix PATH : "${lib.makeBinPath [ python3 ]}" \
        --run "export LD_LIBRARY_PATH=\$LD_LIBRARY_PATH:${lib.makeLibraryPath [ glib libXcursor ]}"
    done
  '';
})

```
JCEF seems to work for me (rendering Markdown preview)
![idea](https://user-images.githubusercontent.com/356257/154711063-abd4e634-73a3-4762-b70d-95986b392352.png)
