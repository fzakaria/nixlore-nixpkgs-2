From: "Luz" <luz666@daum.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] dynablaster-revenge: Init at unstable-2022-04-15
Date: Fri, 25 Mar 2022 19:35:25 +0000
Message-ID: <165781.patch.de807a6dc3d6@nixpkgs.nixlore.dev>
In-Reply-To: <165781@nixpkgs.nixlore.dev>
References: <165781@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/165781/commits/de807a6dc3d64b27ac95f3d71d89abe551fa7399
X-GitHub-Login: Luz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/games/dynablaster-revenge/default.nix | 88 ++++++++++++++++++++++
 pkgs/top-level/all-packages.nix            |  5 ++
 2 files changed, 93 insertions(+)
 create mode 100644 pkgs/games/dynablaster-revenge/default.nix

diff --git a/pkgs/games/dynablaster-revenge/default.nix b/pkgs/games/dynablaster-revenge/default.nix
new file mode 100644
index 000000000000..f5fd53cf103c
--- /dev/null
+++ b/pkgs/games/dynablaster-revenge/default.nix
@@ -0,0 +1,88 @@
+{ stdenv
+, lib
+, mkDerivation
+, fetchFromGitHub
+, qtbase
+, qmake
+, wrapQtAppsHook
+, libGLU
+, SDL2
+, alsa-lib
+
+, isServer ? false
+}:
+
+mkDerivation rec {
+  pname = "dynablaster-revenge"
+    + lib.optionalString isServer "-server";
+  version = "unstable-2022-04-15";
+
+  src = fetchFromGitHub {
+    owner = "varnholt";
+    repo = "dynablaster_revenge";
+    rev = "08fb11fb2d5dd94e1ea0e447d95cccb375dfc7e5";
+    sha256 = "1apc4751l1gscbg8rlmpym2lp9dsvak8sa6s7zy10yg1h6k6c004";
+  };
+
+  postUnpack = ''
+    export sourceRoot=$sourceRoot/${if isServer then "server" else "client"}
+  '';
+
+  postPatch = lib.optionalString isServer ''
+    substituteInPlace server.pro \
+      --replace 'TARGET = server' 'TARGET = ${meta.mainProgram}'
+  '';
+
+  nativeBuildInputs = [
+    qmake
+    wrapQtAppsHook
+  ];
+
+  buildInputs = [
+    qtbase
+  ] ++ lib.optionals (!isServer) ([
+    libGLU
+    SDL2
+  ] ++ lib.optionals stdenv.isLinux [
+    alsa-lib
+  ]);
+
+  installPhase = ''
+    runHook preInstall
+
+  '' + (if stdenv.isDarwin then ''
+    mkdir -p $out/{Applications,bin}
+    mv {,$out/Applications/}${meta.mainProgram}.app
+    ln -s $out/{Applications/${meta.mainProgram}.app/Contents/MacOS,bin}/${meta.mainProgram}
+  '' else ''
+    install -Dm755 {,$out/bin/}${meta.mainProgram}
+  '') + lib.optionalString (!isServer) ''
+    mkdir -p $out/share/dynablaster
+    cp -R data $out/share/dynablaster/
+  '' + ''
+
+    runHook postInstall
+  '';
+
+  preFixup = lib.optionalString (!isServer) ''
+    qtWrapperArgs+=(
+      --run "cd $out/share/dynablaster"
+    )
+  '';
+
+  meta = with lib; {
+    description = "This is a remake of the game Dynablaster, released by Hudson Soft in 1991"
+      + lib.optionalString isServer " (dedicated server)";
+    mainProgram = "dynablaster" + lib.optionalString isServer "-server";
+    homepage = "https://github.com/varnholt/dynablaster_revenge";
+    maintainers = with maintainers; [ luz ];
+    license = with licenses; [ cc-by-nc-40 ];
+    platforms = platforms.all;
+    broken = (!isServer) && (
+      # Missing audio backend code, unplayable even when patched
+      stdenv.isDarwin ||
+      # https://github.com/varnholt/dynablaster_revenge/issues/6
+      stdenv.isAarch64
+    );
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index a7e14257e944..3f1fb98ee5cd 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -3014,6 +3014,11 @@ with pkgs;
     enableSSH = true;
   };
 
+  dynablaster-revenge = libsForQt5.callPackage ../games/dynablaster-revenge { };
+  dynablaster-revenge-server = libsForQt5.callPackage ../games/dynablaster-revenge {
+    isServer = true;
+  };
+
   dynamic-colors = callPackage ../tools/misc/dynamic-colors { };
 
   dyncall = callPackage ../development/libraries/dyncall { };
