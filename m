From: "Andrei Hava" <andrei.hava@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] muon-ssh: init at 2.2.0
Date: Sun, 18 Jun 2023 16:14:22 +0000
Message-ID: <238446.patch.cb16de050514@nixpkgs.nixlore.dev>
In-Reply-To: <238446@nixpkgs.nixlore.dev>
References: <238446@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/238446/commits/cb16de050514d9bec6834a4731db3f35fefff22d
X-GitHub-Login: devpikachu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/networking/muon-ssh/default.nix | 55 ++++++++++++++++++++++
 pkgs/top-level/all-packages.nix            |  2 +
 2 files changed, 57 insertions(+)
 create mode 100644 pkgs/tools/networking/muon-ssh/default.nix

diff --git a/pkgs/tools/networking/muon-ssh/default.nix b/pkgs/tools/networking/muon-ssh/default.nix
new file mode 100644
index 000000000000..2e4ebdde7d1e
--- /dev/null
+++ b/pkgs/tools/networking/muon-ssh/default.nix
@@ -0,0 +1,55 @@
+{ stdenv
+, lib
+, fetchurl
+, dpkg
+, autoPatchelfHook
+, copyDesktopItems
+, makeDesktopItem
+, jdk11
+}:
+
+stdenv.mkDerivation rec {
+  pname = "muon-ssh";
+  version = "2.2.0";
+
+  src = fetchurl {
+    url = "https://github.com/devlinx9/muon-ssh/releases/download/v2.2.0/muonssh_2.2.0.deb";
+    sha256 = "cd7bbbb27f75f5538cef2ab599435251493023222086e165086b57f3ed6fac3a";
+  };
+
+  nativeBuildInputs = [
+    dpkg
+    autoPatchelfHook
+    copyDesktopItems
+    jdk11
+  ];
+
+  buildInputs = [
+    stdenv.cc.cc.lib
+  ];
+
+  unpackPhase = ''
+    dpkg-deb -x ${src} ./
+  '';
+
+  installPhase = ''
+    runHook preInstall
+
+    mv usr $out
+    mv opt $out
+
+    sed -i -e "s|/opt/muonssh/muonssh.jar.*$|$out/opt/muonssh/muonssh.jar|" $out/bin/muonssh
+    sed -i -e "s|Exec=/usr/bin/muonssh.*$|Exec=$out/bin/muonssh|" $out/share/applications/muonssh.desktop
+  '';
+
+  meta = with lib; {
+    description = "Easy and fun way to work with remote servers over SSH.";
+    homepage = "https://github.com/devlinx9/muon-ssh";
+    sourceProvenance = with sourceTypes; [ binaryNativeCode ];
+    license = licenses.gpl3Only;
+    maintainers = with maintainers; [
+      devpikachu
+    ];
+    platforms = [ "x86_64-linux" ];
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index debd2a6ae5e6..2d9422b67729 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -19039,6 +19039,8 @@ with pkgs;
 
   msitools = callPackage ../development/tools/misc/msitools { };
 
+  muon-ssh = callPackage ../tools/networking/muon-ssh { };
+
   haskell-ci = haskell.lib.compose.justStaticExecutables haskellPackages.haskell-ci;
 
   neoload = callPackage ../development/tools/neoload {
