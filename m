From: "Frederick Schwalbe" <frederick@fschwal.be>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] pacmc: init at 0.5.2
Date: Thu, 09 Jun 2022 13:25:03 +0000
Message-ID: <177032.patch.d42bbe534451@nixpkgs.nixlore.dev>
In-Reply-To: <177032@nixpkgs.nixlore.dev>
References: <177032@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/177032/commits/d42bbe53445149c63f0f261189ae5b799e47222b
X-GitHub-Login: lunagl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/games/minecraft/pacmc/default.nix | 39 ++++++++++++++++++++
 pkgs/top-level/all-packages.nix              |  2 +
 2 files changed, 41 insertions(+)
 create mode 100644 pkgs/tools/games/minecraft/pacmc/default.nix

diff --git a/pkgs/tools/games/minecraft/pacmc/default.nix b/pkgs/tools/games/minecraft/pacmc/default.nix
new file mode 100644
index 000000000000..07c6331ce4fe
--- /dev/null
+++ b/pkgs/tools/games/minecraft/pacmc/default.nix
@@ -0,0 +1,39 @@
+{ lib
+, stdenvNoCC
+, fetchzip
+, jre
+, makeWrapper
+}:
+
+stdenvNoCC.mkDerivation rec {
+  pname = "pacmc";
+  version = "0.5.2";
+
+  src = fetchzip {
+    url = "https://github.com/jakobkmar/pacmc/releases/download/${version}/pacmc-${version}.tar";
+    sha256 = "06qskp4n9ik3pya8j61zsi0dz0h2wx1r8w9qldlyp41qrl5g8zl7";
+  };
+
+  nativeBuildInputs = [ makeWrapper ];
+
+  installPhase = ''
+    runHook preInstall
+
+    mkdir -p $out/share/pacmc
+    cp $src/lib/* $out/share/pacmc
+
+    makeWrapper ${jre}/bin/java $out/bin/pacmc \
+      --add-flags "-cp '$out/share/pacmc/*' net.axay.pacmc.cli.ApplicationJvmKt"
+
+    runHook postInstall
+  '';
+
+  meta = with lib; {
+    description = "An easy-to-use package manager for Minecraft mods";
+    homepage = "https://github.com/jakobkmar/pacmc";
+    license = licenses.agpl3Plus;
+    maintainers = with maintainers; [ fschwalbe ];
+    platforms = jre.meta.platforms;
+    sourceProvenance = with sourceTypes; [ binaryBytecode ];
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 874041802402..11f8dcdb36cd 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -1335,6 +1335,8 @@ with pkgs;
 
   ocs-url = libsForQt5.callPackage ../tools/misc/ocs-url { };
 
+  pacmc = callPackage ../tools/games/minecraft/pacmc { };
+
   pferd = callPackage ../tools/misc/pferd {};
 
   q = callPackage ../tools/networking/q {};
