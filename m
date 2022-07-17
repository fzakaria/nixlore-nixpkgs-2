From: "Bruno Bigras" <bigras.bruno@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] diaspora-exastris: init at 1.00.11
Date: Sun, 17 Jul 2022 14:57:17 +0000
Message-ID: <181858.patch.bfd1ab659516@nixpkgs.nixlore.dev>
In-Reply-To: <181858@nixpkgs.nixlore.dev>
References: <181858@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/181858/commits/bfd1ab6595169bfdbef75170adacfc1ccb7a0d58
X-GitHub-Login: bbigras
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/games/diaspora-exastris/default.nix | 74 ++++++++++++++++++++++++
 pkgs/top-level/all-packages.nix          |  4 ++
 2 files changed, 78 insertions(+)
 create mode 100644 pkgs/games/diaspora-exastris/default.nix

diff --git a/pkgs/games/diaspora-exastris/default.nix b/pkgs/games/diaspora-exastris/default.nix
new file mode 100644
index 000000000000..8ff6b4c0fff6
--- /dev/null
+++ b/pkgs/games/diaspora-exastris/default.nix
@@ -0,0 +1,74 @@
+{ lib
+, alsa-lib
+, fetchzip
+, libXxf86vm
+, makeWrapper
+, openjdk
+, stdenv
+, xorg
+, copyDesktopItems
+, makeDesktopItem
+}:
+
+stdenv.mkDerivation rec {
+  pname = "diaspora-exastris";
+  version = "1.00.11";
+
+  src = fetchzip {
+    url = "http://diaspora-exastris.com/wp-content/uploads/2022/10/diaspora-${version}.tar.gz";
+    sha256 = "sha256-ADdaMChzV+XAPtNaOqdEvUgRU1yLO+FF1YN3yuPpZk0=";
+  };
+
+  nativeBuildInputs = [
+    copyDesktopItems
+    makeWrapper
+  ];
+  buildInputs = with xorg; [
+    alsa-lib
+    libXxf86vm
+  ];
+
+  dontBuild = true;
+
+  desktopItems = [
+    (makeDesktopItem {
+      name = "diaspora-exastris";
+      exec = "diaspora-exastris";
+      icon = "diaspora-exastris";
+      comment = meta.description;
+      genericName = "diaspora-exastris";
+      desktopName = "Diaspora-Exastris";
+      categories = [ "Game" ];
+    })
+  ];
+
+  installPhase = ''
+    runHook preInstall
+
+    mkdir -p $out/bin
+    cp -r ./* $out
+
+    wrapProgram $out/diaspora.sh \
+      --prefix PATH : ${lib.makeBinPath [ openjdk ]} \
+      --prefix LD_LIBRARY_PATH : ${lib.makeLibraryPath buildInputs} \
+      --chdir "$out"
+    ln -s $out/diaspora.sh $out/bin/diaspora-exastris
+
+    runHook postInstall
+  '';
+
+  postPatch = ''
+    substituteInPlace diaspora.sh \
+      --replace "diaspora_out.log" "/tmp/diaspora_out.log" \
+      --replace "diaspora_err.log" "/tmp/diaspora_err.log"
+  '';
+
+  meta = with lib; {
+    description = "A sandbox space-based single-player strategy game set in the future";
+    homepage = "https://diaspora-exastris.com";
+    sourceProvenance = with sourceTypes; [ binaryBytecode ];
+    license = licenses.unfree;
+    maintainers = with maintainers; [ bbigras ];
+    changelog = "https://diaspora-exastris.com/development/";
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 2219e2502fbf..a7612b9b7dd2 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -33724,6 +33724,10 @@ with pkgs;
 
   dhewm3 = callPackage ../games/dhewm3 { };
 
+  diaspora-exastris = callPackage ../games/diaspora-exastris {
+    openjdk = openjdk8;
+  };
+
   domination = callPackage ../games/domination { };
 
   duckmarines = callPackage ../games/duckmarines { love = love_0_10; };
