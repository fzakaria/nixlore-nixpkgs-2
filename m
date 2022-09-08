From: "Azat Bahawi" <azat@bahawi.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] aixlog: init at 1.5.0
Date: Thu, 08 Sep 2022 21:30:15 +0000
Message-ID: <190391.patch.48b3da1dcd23@nixpkgs.nixlore.dev>
In-Reply-To: <190391@nixpkgs.nixlore.dev>
References: <190391@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/190391/commits/48b3da1dcd23c488ae854cc3b8b276264911e53e
X-GitHub-Login: azahi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/aixlog/default.nix | 36 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  2 ++
 2 files changed, 38 insertions(+)
 create mode 100644 pkgs/development/libraries/aixlog/default.nix

diff --git a/pkgs/development/libraries/aixlog/default.nix b/pkgs/development/libraries/aixlog/default.nix
new file mode 100644
index 000000000000..282b62702c75
--- /dev/null
+++ b/pkgs/development/libraries/aixlog/default.nix
@@ -0,0 +1,36 @@
+{ lib
+, stdenvNoCC
+, fetchFromGitHub
+}:
+
+stdenvNoCC.mkDerivation rec {
+  pname = "aixlog";
+  version = "1.5.0";
+
+  src = fetchFromGitHub {
+    owner = "badaix";
+    repo = pname;
+    rev = "v${version}";
+    hash = "sha256-Xhle7SODRZlHT3798mYIzBi1Mqjz8ai74/UnbVWetiY=";
+  };
+
+  dontConfigure = true;
+  dontBuild = true;
+  dontFixup = true;
+
+  installPhase = ''
+    runHook preInstall
+
+    install -Dm644 $src/include/aixlog.hpp $out/include/aixlog.hpp
+
+    runHook postInstall
+  '';
+
+  meta = with lib; {
+    description = "Header-only C++ logging library";
+    homepage = "https://github.com/badaix/aixlog";
+    changelog = "https://github.com/badaix/aixlog/releases/tag/${src.rev}";
+    license = licenses.mit;
+    maintainers = with maintainers; [ azahi ];
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index f241e01fbaf4..948d53623248 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -1210,6 +1210,8 @@ with pkgs;
 
   airwindows-lv2 = callPackage ../applications/audio/airwindows-lv2 { };
 
+  aixlog = callPackage ../development/libraries/aixlog { };
+
   aj-snapshot  = callPackage ../applications/audio/aj-snapshot { };
 
   ajour = callPackage ../tools/games/ajour {
