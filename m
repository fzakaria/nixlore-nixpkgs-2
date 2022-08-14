From: "Ivar Scholten" <ivar.scholten@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] am2r-multitroid{,-server}: init at 1.4.2
Date: Sun, 14 Aug 2022 22:21:09 +0000
Message-ID: <186726.patch.98005002c60f@nixpkgs.nixlore.dev>
In-Reply-To: <186726@nixpkgs.nixlore.dev>
References: <186726@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/186726/commits/98005002c60f5935529d3d62080514db44b100e1
X-GitHub-Login: IvarWithoutBones
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/games/am2r/multitroid.nix  | 100 ++++++++++++++++++++++++++++++++
 pkgs/top-level/all-packages.nix |  20 +++++++
 2 files changed, 120 insertions(+)
 create mode 100644 pkgs/games/am2r/multitroid.nix

diff --git a/pkgs/games/am2r/multitroid.nix b/pkgs/games/am2r/multitroid.nix
new file mode 100644
index 000000000000..c5b2ec71015d
--- /dev/null
+++ b/pkgs/games/am2r/multitroid.nix
@@ -0,0 +1,100 @@
+{ lib
+, fetchzip
+, autoPatchelfHook
+, makeWrapper
+
+# 32 bit packages inherited from `all-packages.nix`.
+, stdenv32Bit
+, libX11
+, libXext
+, libXrandr
+, libXxf86vm
+, openal
+, libGLU
+, libglvnd
+, libzip
+, curl
+}:
+
+stdenv32Bit.mkDerivation rec {
+  pname = "am2r-multitroid-server";
+  version = "1.4.2";
+
+  # Building GameMaker games from source is unfortunately a bit involved, so we use the pre-built binaries instead.
+  src = fetchzip {
+    url = "https://github.com/milesthenerd/AM2R-Server/releases/download/v${version}/AM2R_Server_${version}_lin.zip";
+    sha256 = "sha256-7UaoFcpWxM3DKoTvqGK6DMpCyXVp0pSsOrYDpM5SUkI=";
+    stripRoot = false;
+  };
+
+  dontConfigure = true;
+  dontBuild = true;
+
+  nativeBuildInputs = [
+    autoPatchelfHook
+    makeWrapper
+  ];
+
+  buildInputs = [
+    libX11
+    libXext
+    libXrandr
+    libXxf86vm
+    openal
+    libGLU
+    libglvnd
+    libzip
+    curl
+  ];
+
+  installPhase = ''
+    runHook preInstall
+
+    mkdir -p $out/{bin,opt}
+    cp -r ./* $out/opt
+
+    runHook postInstall
+  '';
+
+
+  preFixup = ''
+    # GameMaker games (like this server) link to OpenSSL 1.0.0, which is outdated and insecure.
+    # When attempting to link to newer versions, an error is raised at runtime claiming it cannot find
+    # the outdated version of OpenSSL, even though it has been patched to link to the newer version.
+    # After replacing it with libcurl, versioning is ignored, and the binary starts just fine.
+    patchelf $out/opt/AM2R_Server \
+      --replace-needed libcrypto.so.1.0.0 libcurl.so \
+      --replace-needed libssl.so.1.0.0 libcurl.so
+
+    # An environment variable needs to be set on Mesa to avoid a race related to multithreaded shader compilation.
+    # See https://gitlab.freedesktop.org/mesa/mesa/-/merge_requests/4181 for more information.
+    makeWrapper $out/opt/AM2R_Server $out/bin/AM2R_Server \
+       --set "radeonsi_sync_compile" "true"
+
+    ln -s $out/bin/AM2R_Server $out/bin/am2r-server
+  '';
+
+  # This contains patches usable from the 'am2r' derivation.
+  passthru.client = fetchzip {
+    name = "am2r-multitroid-mod.zip";
+    url = "https://github.com/milesthenerd/AM2R-Multitroid/releases/download/v${version}/Multitroid${builtins.replaceStrings ["."] ["_"] version}VM_Linux.zip";
+    sha256 = "sha256-3rYjwMPmQrfLlyDxoHii1u158fwNnn7S6dX+bkzcyF4=";
+    stripRoot = false;
+
+    meta = with lib; {
+      description = "A multiplayer client mod for AM2R";
+      homepage = "https://github.com/milesthenerd/AM2R-Multitroid";
+      # A custom unfree license is used: https://github.com/milesthenerd/AM2R-Multitroid/blob/v1.4.2/LICENSE
+      license = licenses.unfreeRedistributable;
+    };
+  };
+
+  meta = with lib; {
+    description = "A multiplayer server for AM2R Multitroid clients";
+    homepage = "https://github.com/milesthenerd/AM2R-Server";
+    license = licenses.mit;
+    platforms = [ "i686-linux" ];
+    mainProgram = "AM2R_Server";
+    maintainers = with maintainers; [ ivar ];
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 9126744e22fb..d93f89016220 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -1113,6 +1113,26 @@ with pkgs;
       libXxf86vm;
   };
 
+  am2r-multitroid-server = callPackage ../games/am2r/multitroid.nix {
+    stdenv32Bit = pkgsi686Linux.stdenv;
+
+    inherit (pkgsi686Linux)
+      openal
+      libGLU
+      libglvnd
+      libzip
+      curl;
+    inherit (pkgsi686Linux.xorg)
+      libX11
+      libXext
+      libXrandr
+      libXxf86vm;
+  };
+
+  am2r-multitroid = am2r.override {
+    customClient = am2r-multitroid-server.client;
+  };
+
   amass = callPackage ../tools/networking/amass { };
 
   afew = callPackage ../applications/networking/mailreaders/afew { };
