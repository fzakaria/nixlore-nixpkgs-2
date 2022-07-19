From: =?utf-8?q?Sebastian_Reu=C3=9Fe?= <seb@schattenkopie.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] forge-mtg: init at 1.6.53
Date: Tue, 19 Jul 2022 06:02:57 +0000
Message-ID: <182053.patch.1c79c78648ee@nixpkgs.nixlore.dev>
In-Reply-To: <182053@nixpkgs.nixlore.dev>
References: <182053@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/182053/commits/1c79c78648eec87bf2c9a27a45e1f19079ca1e8d
X-GitHub-Login: eigengrau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/games/forge-mtg/default.nix | 39 ++++++++++++++++++++++++++++++++
 pkgs/top-level/all-packages.nix  |  2 ++
 2 files changed, 41 insertions(+)
 create mode 100644 pkgs/games/forge-mtg/default.nix

diff --git a/pkgs/games/forge-mtg/default.nix b/pkgs/games/forge-mtg/default.nix
new file mode 100644
index 000000000000..b216ab0b7dc7
--- /dev/null
+++ b/pkgs/games/forge-mtg/default.nix
@@ -0,0 +1,39 @@
+{ lib, bzip2, fetchurl, makeWrapper, coreutils, gnused, openjdk, stdenv }:
+stdenv.mkDerivation rec {
+  pname = "forge-mtg";
+  version = "1.6.53";
+
+  src = fetchurl {
+    url = "https://releases.cardforge.org/forge/forge-gui-desktop/${version}/forge-gui-desktop-${version}.tar.bz2";
+    sha256 = "sha256-rRb4PevxKMw4GN0q1oMRRsXQfgZhrNrJ3S++CuctRvA=";
+  };
+  sourceRoot = ".";
+
+  dontBuild = true;
+
+  nativeBuildInputs = [ bzip2 makeWrapper ];
+
+  installPhase = ''
+    runHook preInstall
+    mkdir -vp $out/{bin,share/forge}
+    cp -var . $out/share/forge
+    runHook postInstall
+  '';
+  preFixup = ''
+    for commandToInstall in forge forge-adventure; do
+      chmod 555 $out/share/forge/$commandToInstall.sh
+      makeWrapper $out/share/forge/$commandToInstall.sh $out/bin/$commandToInstall \
+        --prefix PATH : ${lib.makeBinPath [ coreutils openjdk gnused ]} \
+        --set JAVA_HOME ${openjdk}/lib/openjdk
+    done
+  '';
+
+  meta = with lib; {
+    description = "Magic: the Gathering card game with rules enforcement";
+    homepage = "https://www.slightlymagic.net/forum/viewforum.php?f=26";
+    platforms = openjdk.meta.platforms;
+    license = licenses.gpl3Plus;
+    sourceProvenance = with sourceTypes; [ binaryBytecode ];
+    maintainers = with maintainers; [ eigengrau ];
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index a70e90501810..793af16603ca 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -32773,6 +32773,8 @@ with pkgs;
 
   flock = callPackage ../development/tools/flock { };
 
+  forge-mtg = callPackage ../games/forge-mtg { };
+
   freecell-solver = callPackage ../games/freecell-solver { };
 
   freeciv = callPackage ../games/freeciv {
