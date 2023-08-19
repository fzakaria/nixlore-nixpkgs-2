From: "pokon548" <pokon548@hotmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] zulu{13-20}: init; zulu11: 11.62.17 -> 11.66.15
Date: Sat, 19 Aug 2023 08:31:21 +0000
Message-ID: <250144.patch.7a0b7a6b6d56@nixpkgs.nixlore.dev>
In-Reply-To: <250144@nixpkgs.nixlore.dev>
References: <250144@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/250144/commits/7a0b7a6b6d560dbf5ce195118daed6478f4dc13b
X-GitHub-Login: pokon548
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/compilers/zulu/11.nix      | 125 +++++++++++++++++
 pkgs/development/compilers/zulu/13.nix      | 147 ++++++++++++++++++++
 pkgs/development/compilers/zulu/15.nix      | 138 ++++++++++++++++++
 pkgs/development/compilers/zulu/17.nix      | 130 +++++++++++++++++
 pkgs/development/compilers/zulu/19.nix      | 125 +++++++++++++++++
 pkgs/development/compilers/zulu/default.nix |  57 ++++----
 pkgs/top-level/all-packages.nix             |   5 +
 7 files changed, 700 insertions(+), 27 deletions(-)
 create mode 100644 pkgs/development/compilers/zulu/11.nix
 create mode 100644 pkgs/development/compilers/zulu/13.nix
 create mode 100644 pkgs/development/compilers/zulu/15.nix
 create mode 100644 pkgs/development/compilers/zulu/17.nix
 create mode 100644 pkgs/development/compilers/zulu/19.nix

diff --git a/pkgs/development/compilers/zulu/11.nix b/pkgs/development/compilers/zulu/11.nix
new file mode 100644
index 000000000000..aa008c277e97
--- /dev/null
+++ b/pkgs/development/compilers/zulu/11.nix
@@ -0,0 +1,125 @@
+{ stdenv
+, lib
+, fetchurl
+, autoPatchelfHook
+, unzip
+, makeWrapper
+, setJavaClassPath
+, zulu
+# minimum dependencies
+, alsa-lib
+, fontconfig
+, freetype
+, zlib
+, xorg
+# runtime dependencies
+, cups
+# runtime dependencies for GTK+ Look and Feel
+, gtkSupport ? stdenv.isLinux
+, cairo
+, glib
+, gtk3
+}:
+
+let
+  version = "11.66.15";
+  openjdk = "11.0.20";
+
+  sha256_x64_linux = "sha256-o0tAT4egimEUizjhQW2DcYnh33oEDZSedDYz2vRpWjw=";
+  sha256_x64_darwin = "sha256-Ffy1oa9qyTVn4mtB6+YRNTnLL3qeIy6NukebBLRZyLA=";
+  sha256_aarch64_darwin = "sha256-5bgcvYUiuCSibBCj9ZkN/2LBGtUcIlsmFAs7eloMv14=";
+
+  platform = if stdenv.isDarwin then "macosx" else "linux";
+  hash = if stdenv.isAarch64 && stdenv.isDarwin then sha256_aarch64_darwin else if stdenv.isDarwin then sha256_x64_darwin else sha256_x64_linux;
+  extension = "tar.gz";
+  architecture = if stdenv.isAarch64 then "aarch64" else "x64";
+
+  runtimeDependencies = [
+    cups
+  ] ++ lib.optionals gtkSupport [
+    cairo glib gtk3
+  ];
+  runtimeLibraryPath = lib.makeLibraryPath runtimeDependencies;
+
+in stdenv.mkDerivation {
+  inherit version openjdk platform hash extension;
+
+  pname = "zulu";
+
+  src = fetchurl {
+    url = "https://cdn.azul.com/zulu/bin/zulu${version}-ca-jdk${openjdk}-${platform}_${architecture}.${extension}";
+    sha256 = hash;
+  };
+
+  buildInputs = lib.optionals stdenv.isLinux [
+    alsa-lib # libasound.so wanted by lib/libjsound.so
+    fontconfig
+    freetype
+    stdenv.cc.cc # libstdc++.so.6
+    xorg.libX11
+    xorg.libXext
+    xorg.libXi
+    xorg.libXrender
+    xorg.libXtst
+    zlib
+  ];
+
+  nativeBuildInputs = [
+    makeWrapper
+  ] ++ lib.optionals stdenv.isLinux [
+    autoPatchelfHook
+  ] ++ lib.optionals stdenv.isDarwin [
+    unzip
+  ];
+
+  installPhase = ''
+    runHook preInstall
+
+    mkdir -p $out
+    cp -r ./* "$out/"
+  '' + lib.optionalString stdenv.isLinux ''
+    # jni.h expects jni_md.h to be in the header search path.
+    ln -s $out/include/linux/*_md.h $out/include/
+  '' + ''
+    mkdir -p $out/nix-support
+    printWords ${setJavaClassPath} > $out/nix-support/propagated-build-inputs
+
+    # Set JAVA_HOME automatically.
+    cat <<EOF >> $out/nix-support/setup-hook
+    if [ -z "\''${JAVA_HOME-}" ]; then export JAVA_HOME=$out; fi
+    EOF
+  '' + lib.optionalString stdenv.isLinux ''
+    # We cannot use -exec since wrapProgram is a function but not a command.
+    #
+    # jspawnhelper is executed from JVM, so it doesn't need to wrap it, and it
+    # breaks building OpenJDK (#114495).
+    for bin in $( find "$out" -executable -type f -not -name jspawnhelper ); do
+      wrapProgram "$bin" --prefix LD_LIBRARY_PATH : "${runtimeLibraryPath}"
+    done
+  '' + ''
+    runHook postInstall
+  '';
+
+  preFixup = ''
+    find "$out" -name libfontmanager.so -exec \
+      patchelf --add-needed libfontconfig.so {} \;
+  '';
+
+  passthru = {
+    home = zulu;
+  };
+
+  meta = with lib; {
+    homepage = "https://www.azul.com/products/zulu/";
+    sourceProvenance = with sourceTypes; [ binaryBytecode binaryNativeCode ];
+    license = licenses.gpl2;
+    description = "Certified builds of OpenJDK";
+    longDescription = ''
+      Certified builds of OpenJDK that can be deployed across multiple
+      operating systems, containers, hypervisors and Cloud platforms.
+    '';
+    maintainers = with maintainers; [ ];
+    platforms = [ "x86_64-linux" "x86_64-darwin" "aarch64-darwin" ];
+    mainProgram = "java";
+  };
+}
diff --git a/pkgs/development/compilers/zulu/13.nix b/pkgs/development/compilers/zulu/13.nix
new file mode 100644
index 000000000000..24da7ba4a42b
--- /dev/null
+++ b/pkgs/development/compilers/zulu/13.nix
@@ -0,0 +1,147 @@
+{ stdenv
+, lib
+, fetchurl
+, autoPatchelfHook
+, unzip
+, makeWrapper
+, setJavaClassPath
+, zulu
+# minimum dependencies
+, alsa-lib
+, fontconfig
+, freetype
+, zlib
+, xorg
+# runtime dependencies
+, cups
+# runtime dependencies for GTK+ Look and Feel
+, gtkSupport ? stdenv.isLinux
+, cairo
+, glib
+, gtk3
+}:
+
+let
+  version = "13.54.17";
+  openjdk = "13.0.14";
+
+  sha256_x64_linux = "sha256-ZYictM9B2CM1GhbFfghwuKsPLPHUGHclQgF4DUhOXe0=";
+  sha256_i686_linux = "sha256-pMhR3XskxXfCSJtW+RsESKUErdUY5u3109qC+julZeM=";
+  sha256_aarch64_linux = "sha256-XxRV8NZUG+l+QGMwEUtGL1nCmTWBs7h+ORg48VaxHYo=";
+  sha256_x64_darwin = "sha256-AYewUjHVbWlu9zPcWsE5xFQw5G+pMKO6/YuitPl4MOE=";
+  sha256_aarch64_darwin = "sha256-MCVTuhjgMXNqid9hyiEuJl1W8hHik1MafNJ9NmMyWi8=";
+
+  platform = if stdenv.isDarwin then "macosx" else "linux";
+  hash = if stdenv.isAarch64 && stdenv.isDarwin then
+    sha256_aarch64_darwin
+  else if stdenv.isDarwin then
+    sha256_x64_darwin
+  else if stdenv.isAarch64 then
+    sha256_aarch64_linux
+  else if stdenv.isi686 then
+    sha256_i686_linux
+  else
+    sha256_x64_linux;
+  extension = "tar.gz";
+  architecture = if stdenv.isAarch64 then
+    "aarch64"
+  else if stdenv.isi686 then
+    "i686"
+  else
+    "x64";
+
+  runtimeDependencies = [
+    cups
+  ] ++ lib.optionals gtkSupport [
+    cairo glib gtk3
+  ];
+  runtimeLibraryPath = lib.makeLibraryPath runtimeDependencies;
+
+in stdenv.mkDerivation {
+  inherit version openjdk platform hash extension;
+
+  pname = "zulu";
+
+  src = fetchurl {
+    url = "https://cdn.azul.com/zulu/bin/zulu${version}-ca-jdk${openjdk}-${platform}_${architecture}.${extension}";
+    sha256 = hash;
+  };
+
+  buildInputs = lib.optionals stdenv.isLinux [
+    alsa-lib # libasound.so wanted by lib/libjsound.so
+    fontconfig
+    freetype
+    stdenv.cc.cc # libstdc++.so.6
+    xorg.libX11
+    xorg.libXext
+    xorg.libXi
+    xorg.libXrender
+    xorg.libXtst
+    zlib
+  ];
+
+  nativeBuildInputs = [
+    makeWrapper
+  ] ++ lib.optionals stdenv.isLinux [
+    autoPatchelfHook
+  ] ++ lib.optionals stdenv.isDarwin [
+    unzip
+  ];
+
+  installPhase = ''
+    runHook preInstall
+
+    mkdir -p $out
+    cp -r ./* "$out/"
+  '' + lib.optionalString stdenv.isLinux ''
+    # jni.h expects jni_md.h to be in the header search path.
+    ln -s $out/include/linux/*_md.h $out/include/
+  '' + ''
+    mkdir -p $out/nix-support
+    printWords ${setJavaClassPath} > $out/nix-support/propagated-build-inputs
+
+    # Set JAVA_HOME automatically.
+    cat <<EOF >> $out/nix-support/setup-hook
+    if [ -z "\''${JAVA_HOME-}" ]; then export JAVA_HOME=$out; fi
+    EOF
+  '' + lib.optionalString stdenv.isLinux ''
+    # We cannot use -exec since wrapProgram is a function but not a command.
+    #
+    # jspawnhelper is executed from JVM, so it doesn't need to wrap it, and it
+    # breaks building OpenJDK (#114495).
+    for bin in $( find "$out" -executable -type f -not -name jspawnhelper ); do
+      wrapProgram "$bin" --prefix LD_LIBRARY_PATH : "${runtimeLibraryPath}"
+    done
+  '' + ''
+    runHook postInstall
+  '';
+
+  preFixup = ''
+    find "$out" -name libfontmanager.so -exec \
+      patchelf --add-needed libfontconfig.so {} \;
+  '';
+
+  passthru = {
+    home = zulu;
+  };
+
+  meta = with lib; {
+    homepage = "https://www.azul.com/products/zulu/";
+    sourceProvenance = with sourceTypes; [ binaryBytecode binaryNativeCode ];
+    license = licenses.gpl2;
+    description = "Certified builds of OpenJDK";
+    longDescription = ''
+      Certified builds of OpenJDK that can be deployed across multiple
+      operating systems, containers, hypervisors and Cloud platforms.
+    '';
+    maintainers = with maintainers; [ ];
+    platforms = [
+      "x86_64-linux"
+      "i686-linux"
+      "x86_64-darwin"
+      "aarch64-linux"
+      "aarch64-darwin"
+    ];
+    mainProgram = "java";
+  };
+}
diff --git a/pkgs/development/compilers/zulu/15.nix b/pkgs/development/compilers/zulu/15.nix
new file mode 100644
index 000000000000..2111b66a089e
--- /dev/null
+++ b/pkgs/development/compilers/zulu/15.nix
@@ -0,0 +1,138 @@
+{ stdenv
+, lib
+, fetchurl
+, autoPatchelfHook
+, unzip
+, makeWrapper
+, setJavaClassPath
+, zulu
+# minimum dependencies
+, alsa-lib
+, fontconfig
+, freetype
+, zlib
+, xorg
+# runtime dependencies
+, cups
+# runtime dependencies for GTK+ Look and Feel
+, gtkSupport ? stdenv.isLinux
+, cairo
+, glib
+, gtk3 }:
+
+let
+  version = "15.46.17";
+  openjdk = "15.0.10";
+
+  sha256_x64_linux = "sha256-J45vhSmgBH77x0dTiPoj3uJHrz4wGwDx3JxDB5W6b+E=";
+  sha256_i686_linux = "sha256-kubLcx7a9y+Ei29lwJlM7i0ClU1mRMJNyfZjg+EIdBU=";
+  sha256_aarch64_linux = "sha256-EJeG95fFsteEHzlKO8kZtQoe2dJKPytfuy8SYN/3KRg=";
+  sha256_x64_darwin = "sha256-uzdtXwzTCSh8e12YxVztd4CkQqJiU4I0sdmVD7DGNG0=";
+  sha256_aarch64_darwin = "sha256-LWddzIITCQds30sjZsPmz/k8ZZpvKYiHYpez8PLKTB8=";
+
+  platform = if stdenv.isDarwin then "macosx" else "linux";
+  hash = if stdenv.isAarch64 && stdenv.isDarwin then
+    sha256_aarch64_darwin
+  else if stdenv.isDarwin then
+    sha256_x64_darwin
+  else if stdenv.isAarch64 then
+    sha256_aarch64_linux
+  else if stdenv.isi686 then
+    sha256_i686_linux
+  else
+    sha256_x64_linux;
+  extension = "tar.gz";
+  architecture = if stdenv.isAarch64 then
+    "aarch64"
+  else if stdenv.isi686 then
+    "i686"
+  else
+    "x64";
+
+  runtimeDependencies = [ cups ]
+    ++ lib.optionals gtkSupport [ cairo glib gtk3 ];
+  runtimeLibraryPath = lib.makeLibraryPath runtimeDependencies;
+
+in stdenv.mkDerivation {
+  inherit version openjdk platform hash extension;
+
+  pname = "zulu";
+
+  src = fetchurl {
+    url =
+      "https://cdn.azul.com/zulu/bin/zulu${version}-ca-jdk${openjdk}-${platform}_${architecture}.${extension}";
+    sha256 = hash;
+  };
+
+  buildInputs = lib.optionals stdenv.isLinux [
+    alsa-lib # libasound.so wanted by lib/libjsound.so
+    fontconfig
+    freetype
+    stdenv.cc.cc # libstdc++.so.6
+    xorg.libX11
+    xorg.libXext
+    xorg.libXi
+    xorg.libXrender
+    xorg.libXtst
+    zlib
+  ];
+
+  nativeBuildInputs = [ makeWrapper ]
+    ++ lib.optionals stdenv.isLinux [ autoPatchelfHook ]
+    ++ lib.optionals stdenv.isDarwin [ unzip ];
+
+  installPhase = ''
+    runHook preInstall
+
+    mkdir -p $out
+    cp -r ./* "$out/"
+  '' + lib.optionalString stdenv.isLinux ''
+    # jni.h expects jni_md.h to be in the header search path.
+    ln -s $out/include/linux/*_md.h $out/include/
+  '' + ''
+    mkdir -p $out/nix-support
+    printWords ${setJavaClassPath} > $out/nix-support/propagated-build-inputs
+
+    # Set JAVA_HOME automatically.
+    cat <<EOF >> $out/nix-support/setup-hook
+    if [ -z "\''${JAVA_HOME-}" ]; then export JAVA_HOME=$out; fi
+    EOF
+  '' + lib.optionalString stdenv.isLinux ''
+    # We cannot use -exec since wrapProgram is a function but not a command.
+    #
+    # jspawnhelper is executed from JVM, so it doesn't need to wrap it, and it
+    # breaks building OpenJDK (#114495).
+    for bin in $( find "$out" -executable -type f -not -name jspawnhelper ); do
+      wrapProgram "$bin" --prefix LD_LIBRARY_PATH : "${runtimeLibraryPath}"
+    done
+  '' + ''
+    runHook postInstall
+  '';
+
+  preFixup = ''
+    find "$out" -name libfontmanager.so -exec \
+      patchelf --add-needed libfontconfig.so {} \;
+  '';
+
+  passthru = { home = zulu; };
+
+  meta = with lib; {
+    homepage = "https://www.azul.com/products/zulu/";
+    sourceProvenance = with sourceTypes; [ binaryBytecode binaryNativeCode ];
+    license = licenses.gpl2;
+    description = "Certified builds of OpenJDK";
+    longDescription = ''
+      Certified builds of OpenJDK that can be deployed across multiple
+      operating systems, containers, hypervisors and Cloud platforms.
+    '';
+    maintainers = with maintainers; [ ];
+    platforms = [
+      "x86_64-linux"
+      "i686-linux"
+      "x86_64-darwin"
+      "aarch64-linux"
+      "aarch64-darwin"
+    ];
+    mainProgram = "java";
+  };
+}
diff --git a/pkgs/development/compilers/zulu/17.nix b/pkgs/development/compilers/zulu/17.nix
new file mode 100644
index 000000000000..ef9ce4ae256d
--- /dev/null
+++ b/pkgs/development/compilers/zulu/17.nix
@@ -0,0 +1,130 @@
+{ stdenv
+, lib
+, fetchurl
+, autoPatchelfHook
+, unzip
+, makeWrapper
+, setJavaClassPath
+, zulu
+# minimum dependencies
+, alsa-lib
+, fontconfig
+, freetype
+, zlib
+, xorg
+# runtime dependencies
+, cups
+# runtime dependencies for GTK+ Look and Feel
+, gtkSupport ? stdenv.isLinux
+, cairo
+, glib
+, gtk3 }:
+
+let
+  version = "17.44.15";
+  openjdk = "17.0.8";
+
+  sha256_x64_linux = "sha256-Pm27+aXMGhgGUlUu4FtNRfxW9b5dcBWdLTvBidYSeTA=";
+  sha256_i686_linux = "sha256-94XMV5w41BCoCghhnMPzzUVFGTI6ocQc5lPveWNQSXg=";
+  sha256_x64_darwin = "sha256-dAdQNasAqo66pxxItCth7fNPsm+bjnJLzLwo5GHR9uQ=";
+  sha256_aarch64_darwin = "sha256-GR/BT9Xp7NwGMubPpUpJFxHu6zSPz6RL1l0kwdzWd3M=";
+
+  platform = if stdenv.isDarwin then "macosx" else "linux";
+  hash = if stdenv.isAarch64 && stdenv.isDarwin then
+    sha256_aarch64_darwin
+  else if stdenv.isDarwin then
+    sha256_x64_darwin
+  else if stdenv.isi686 then
+    sha256_i686_linux
+  else
+    sha256_x64_linux;
+  extension = if stdenv.isDarwin then "tar.gz" else "zip";
+  architecture = if stdenv.isAarch64 then
+    "aarch64"
+  else if stdenv.isi686 then
+    "i686"
+  else
+    "x64";
+
+  runtimeDependencies = [ cups ]
+    ++ lib.optionals gtkSupport [ cairo glib gtk3 ];
+  runtimeLibraryPath = lib.makeLibraryPath runtimeDependencies;
+
+in stdenv.mkDerivation {
+  inherit version openjdk platform hash extension;
+
+  pname = "zulu";
+
+  src = fetchurl {
+    url =
+      "https://cdn.azul.com/zulu/bin/zulu${version}-ca-jdk${openjdk}-${platform}_${architecture}.${extension}";
+    sha256 = hash;
+  };
+
+  buildInputs = lib.optionals stdenv.isLinux [
+    alsa-lib # libasound.so wanted by lib/libjsound.so
+    fontconfig
+    freetype
+    stdenv.cc.cc # libstdc++.so.6
+    xorg.libX11
+    xorg.libXext
+    xorg.libXi
+    xorg.libXrender
+    xorg.libXtst
+    zlib
+  ];
+
+  nativeBuildInputs = [ makeWrapper ]
+    ++ lib.optionals stdenv.isLinux [ unzip ]
+    ++ lib.optionals stdenv.isDarwin [ autoPatchelfHook ];
+
+  installPhase = ''
+    runHook preInstall
+
+    mkdir -p $out
+    cp -r ./* "$out/"
+  '' + lib.optionalString stdenv.isLinux ''
+    # jni.h expects jni_md.h to be in the header search path.
+    ln -s $out/include/linux/*_md.h $out/include/
+  '' + ''
+    mkdir -p $out/nix-support
+    printWords ${setJavaClassPath} > $out/nix-support/propagated-build-inputs
+
+    # Set JAVA_HOME automatically.
+    cat <<EOF >> $out/nix-support/setup-hook
+    if [ -z "\''${JAVA_HOME-}" ]; then export JAVA_HOME=$out; fi
+    EOF
+  '' + lib.optionalString stdenv.isLinux ''
+    # We cannot use -exec since wrapProgram is a function but not a command.
+    #
+    # jspawnhelper is executed from JVM, so it doesn't need to wrap it, and it
+    # breaks building OpenJDK (#114495).
+    for bin in $( find "$out" -executable -type f -not -name jspawnhelper ); do
+      wrapProgram "$bin" --prefix LD_LIBRARY_PATH : "${runtimeLibraryPath}"
+    done
+  '' + ''
+    runHook postInstall
+  '';
+
+  preFixup = ''
+    find "$out" -name libfontmanager.so -exec \
+      patchelf --add-needed libfontconfig.so {} \;
+  '';
+
+  passthru = { home = zulu; };
+
+  meta = with lib; {
+    homepage = "https://www.azul.com/products/zulu/";
+    sourceProvenance = with sourceTypes; [ binaryBytecode binaryNativeCode ];
+    license = licenses.gpl2;
+    description = "Certified builds of OpenJDK";
+    longDescription = ''
+      Certified builds of OpenJDK that can be deployed across multiple
+      operating systems, containers, hypervisors and Cloud platforms.
+    '';
+    maintainers = with maintainers; [ ];
+    platforms =
+      [ "x86_64-linux" "x86_64-darwin" "i686-linux" "aarch64-darwin" ];
+    mainProgram = "java";
+  };
+}
diff --git a/pkgs/development/compilers/zulu/19.nix b/pkgs/development/compilers/zulu/19.nix
new file mode 100644
index 000000000000..881477446e28
--- /dev/null
+++ b/pkgs/development/compilers/zulu/19.nix
@@ -0,0 +1,125 @@
+{ stdenv
+, lib
+, fetchurl
+, autoPatchelfHook
+, unzip
+, makeWrapper
+, setJavaClassPath
+, zulu
+# minimum dependencies
+, alsa-lib
+, fontconfig
+, freetype
+, zlib
+, xorg
+# runtime dependencies
+, cups
+# runtime dependencies for GTK+ Look and Feel
+, gtkSupport ? stdenv.isLinux
+, cairo
+, glib
+, gtk3 }:
+
+let
+  version = "19.32.13";
+  openjdk = "19.0.2";
+
+  sha256_x64_linux = "sha256-SplK3tHZs1JY1UOlnUlj0mh6EJSoGLeaIfACc/u8W8o=";
+  sha256_aarch64_linux = "sha256-diFu+mnkSP5IfVcxA3KuoN8c8VuCl0yEqMsNl+uTQWU=";
+  sha256_x64_darwin = "sha256-KARXWumsY+OcqpEOV2EL9SsPni1nGSipjRji/Mn2KsE=";
+  sha256_aarch64_darwin = "sha256-F30FjZaLL756X/Xs6xjNwW9jds4pEATxoxOeeLL7Y5E=";
+
+  platform = if stdenv.isDarwin then "macosx" else "linux";
+  hash = if stdenv.isAarch64 && stdenv.isDarwin then
+    sha256_aarch64_darwin
+  else if stdenv.isDarwin then
+    sha256_x64_darwin
+  else if stdenv.isAarch64 then
+    sha256_aarch64_linux
+  else
+    sha256_x64_linux;
+  extension = "tar.gz";
+  architecture = if stdenv.isAarch64 then "aarch64" else "x64";
+
+  runtimeDependencies = [ cups ]
+    ++ lib.optionals gtkSupport [ cairo glib gtk3 ];
+  runtimeLibraryPath = lib.makeLibraryPath runtimeDependencies;
+
+in stdenv.mkDerivation {
+  inherit version openjdk platform hash extension;
+
+  pname = "zulu";
+
+  src = fetchurl {
+    url =
+      "https://cdn.azul.com/zulu/bin/zulu${version}-ca-jdk${openjdk}-${platform}_${architecture}.${extension}";
+    sha256 = hash;
+  };
+
+  buildInputs = lib.optionals stdenv.isLinux [
+    alsa-lib # libasound.so wanted by lib/libjsound.so
+    fontconfig
+    freetype
+    stdenv.cc.cc # libstdc++.so.6
+    xorg.libX11
+    xorg.libXext
+    xorg.libXi
+    xorg.libXrender
+    xorg.libXtst
+    zlib
+  ];
+
+  nativeBuildInputs = [ makeWrapper ]
+    ++ lib.optionals stdenv.isLinux [ autoPatchelfHook ]
+    ++ lib.optionals stdenv.isDarwin [ unzip ];
+
+  installPhase = ''
+    runHook preInstall
+
+    mkdir -p $out
+    cp -r ./* "$out/"
+  '' + lib.optionalString stdenv.isLinux ''
+    # jni.h expects jni_md.h to be in the header search path.
+    ln -s $out/include/linux/*_md.h $out/include/
+  '' + ''
+    mkdir -p $out/nix-support
+    printWords ${setJavaClassPath} > $out/nix-support/propagated-build-inputs
+
+    # Set JAVA_HOME automatically.
+    cat <<EOF >> $out/nix-support/setup-hook
+    if [ -z "\''${JAVA_HOME-}" ]; then export JAVA_HOME=$out; fi
+    EOF
+  '' + lib.optionalString stdenv.isLinux ''
+    # We cannot use -exec since wrapProgram is a function but not a command.
+    #
+    # jspawnhelper is executed from JVM, so it doesn't need to wrap it, and it
+    # breaks building OpenJDK (#114495).
+    for bin in $( find "$out" -executable -type f -not -name jspawnhelper ); do
+      wrapProgram "$bin" --prefix LD_LIBRARY_PATH : "${runtimeLibraryPath}"
+    done
+  '' + ''
+    runHook postInstall
+  '';
+
+  preFixup = ''
+    find "$out" -name libfontmanager.so -exec \
+      patchelf --add-needed libfontconfig.so {} \;
+  '';
+
+  passthru = { home = zulu; };
+
+  meta = with lib; {
+    homepage = "https://www.azul.com/products/zulu/";
+    sourceProvenance = with sourceTypes; [ binaryBytecode binaryNativeCode ];
+    license = licenses.gpl2;
+    description = "Certified builds of OpenJDK";
+    longDescription = ''
+      Certified builds of OpenJDK that can be deployed across multiple
+      operating systems, containers, hypervisors and Cloud platforms.
+    '';
+    maintainers = with maintainers; [ ];
+    platforms =
+      [ "x86_64-linux" "x86_64-darwin" "aarch64-linux" "aarch64-darwin" ];
+    mainProgram = "java";
+  };
+}
diff --git a/pkgs/development/compilers/zulu/default.nix b/pkgs/development/compilers/zulu/default.nix
index 045aa4e5abae..bed4595578b9 100644
--- a/pkgs/development/compilers/zulu/default.nix
+++ b/pkgs/development/compilers/zulu/default.nix
@@ -18,27 +18,34 @@
 , gtkSupport ? stdenv.isLinux
 , cairo
 , glib
-, gtk3
-}:
+, gtk3 }:
 
 let
-  version = "11.62.17";
-  openjdk = "11.0.18";
+  version = "20.32.11";
+  openjdk = "20.0.2";
 
-  sha256_x64_linux = "sha256-b65oEbDzrrsUw+WaX94USBz/QS74yiMiGZPxqzMmmqs=";
-  sha256_x64_darwin = "sha256-nRRWTWiog8bRblmmPIPE5YibA34St3ZrJpZN91qEDUg=";
-  sha256_aarch64_darwin = "sha256-TBTrBxOfGo6MV+Md49P3sDfqVG1e+NraqfVbw9WTppk=";
+  sha256_x64_linux = "sha256-sq9EKhN6w6YyJ4vPXRSlIf6UbDU/Lfsyh15yvBbmMjo=";
+  sha256_aarch64_linux = "sha256-NpPb64PwDl5VESDO1+tINjtW4+4D+D2PeyPeQ8aIirw=";
+  sha256_x64_darwin = "sha256-PdOHIwaFR1C3tMuFEfelSEXHGYI5WQW4YUe+NGLxA0c=";
+  sha256_aarch64_darwin = "sha256-lJ5FabM1uQnqZgwtFfcRt/mHMz+4UwnvlifcdOmlbJs=";
 
   platform = if stdenv.isDarwin then "macosx" else "linux";
-  hash = if stdenv.isAarch64 && stdenv.isDarwin then sha256_aarch64_darwin else if stdenv.isDarwin then sha256_x64_darwin else sha256_x64_linux;
-  extension = if stdenv.isDarwin then "zip" else "tar.gz";
-  architecture = if stdenv.isAarch64 then "aarch64" else "x64";
+  hash = if stdenv.isAarch64 && stdenv.isDarwin then
+    sha256_aarch64_darwin
+  else if stdenv.isDarwin then
+    sha256_x64_darwin
+  else if stdenv.isAarch64 then
+    sha256_aarch64_linux
+  else
+    sha256_x64_linux;
+  extension = "tar.gz";
+  architecture = if stdenv.isAarch64 then
+    "aarch64"
+  else
+    "x64";
 
-  runtimeDependencies = [
-    cups
-  ] ++ lib.optionals gtkSupport [
-    cairo glib gtk3
-  ];
+  runtimeDependencies = [ cups ]
+    ++ lib.optionals gtkSupport [ cairo glib gtk3 ];
   runtimeLibraryPath = lib.makeLibraryPath runtimeDependencies;
 
 in stdenv.mkDerivation {
@@ -47,7 +54,8 @@ in stdenv.mkDerivation {
   pname = "zulu";
 
   src = fetchurl {
-    url = "https://cdn.azul.com/zulu/bin/zulu${version}-ca-jdk${openjdk}-${platform}_${architecture}.${extension}";
+    url =
+      "https://cdn.azul.com/zulu/bin/zulu${version}-ca-jdk${openjdk}-${platform}_${architecture}.${extension}";
     sha256 = hash;
   };
 
@@ -64,13 +72,9 @@ in stdenv.mkDerivation {
     zlib
   ];
 
-  nativeBuildInputs = [
-    makeWrapper
-  ] ++ lib.optionals stdenv.isLinux [
-    autoPatchelfHook
-  ] ++ lib.optionals stdenv.isDarwin [
-    unzip
-  ];
+  nativeBuildInputs = [ makeWrapper ]
+    ++ lib.optionals stdenv.isLinux [ autoPatchelfHook ]
+    ++ lib.optionals stdenv.isDarwin [ unzip ];
 
   installPhase = ''
     runHook preInstall
@@ -105,9 +109,7 @@ in stdenv.mkDerivation {
       patchelf --add-needed libfontconfig.so {} \;
   '';
 
-  passthru = {
-    home = zulu;
-  };
+  passthru = { home = zulu; };
 
   meta = with lib; {
     homepage = "https://www.azul.com/products/zulu/";
@@ -119,7 +121,8 @@ in stdenv.mkDerivation {
       operating systems, containers, hypervisors and Cloud platforms.
     '';
     maintainers = with maintainers; [ ];
-    platforms = [ "x86_64-linux" "x86_64-darwin" "aarch64-darwin" ];
+    platforms =
+      [ "x86_64-linux" "x86_64-darwin" "aarch64-linux" "aarch64-darwin" ];
     mainProgram = "java";
   };
 }
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 4915ab18a3ae..43896991be56 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -17469,6 +17469,11 @@ with pkgs;
 
   zulip-term = callPackage ../applications/networking/instant-messengers/zulip-term { };
 
+  zulu19 = callPackage ../development/compilers/zulu/19.nix { };
+  zulu17 = callPackage ../development/compilers/zulu/17.nix { };
+  zulu15 = callPackage ../development/compilers/zulu/15.nix { };
+  zulu13 = callPackage ../development/compilers/zulu/13.nix { };
+  zulu11 = callPackage ../development/compilers/zulu/11.nix { };
   zulu8 = callPackage ../development/compilers/zulu/8.nix { };
   zulu = callPackage ../development/compilers/zulu { };
 
