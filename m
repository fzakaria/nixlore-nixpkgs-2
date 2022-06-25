From: "Jonas Heinrich" <onny@project-insanity.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] speek: init at 1.6.0
Date: Sat, 25 Jun 2022 08:52:38 +0000
Message-ID: <178959.patch.a62260b22d6d@nixpkgs.nixlore.dev>
In-Reply-To: <178959@nixpkgs.nixlore.dev>
References: <178959@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/178959/commits/a62260b22d6d70784ef59e0323972b8f6cca5343
X-GitHub-Login: onny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../instant-messengers/speek/default.nix      | 43 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  2 +
 2 files changed, 45 insertions(+)
 create mode 100644 pkgs/applications/networking/instant-messengers/speek/default.nix

diff --git a/pkgs/applications/networking/instant-messengers/speek/default.nix b/pkgs/applications/networking/instant-messengers/speek/default.nix
new file mode 100644
index 000000000000..6372c7aa536c
--- /dev/null
+++ b/pkgs/applications/networking/instant-messengers/speek/default.nix
@@ -0,0 +1,43 @@
+{ lib
+, stdenv
+, fetchFromGitHub
+, qmake
+, pkg-config
+, wrapQtAppsHook
+, protobuf
+}:
+
+stdenv.mkDerivation rec {
+  pname = "speek";
+  version = "1.6.0";
+
+  src = fetchFromGitHub {
+    owner = "Speek-App";
+    repo = "Speek";
+    rev = "v${version}-release";
+    sha256 = "sha256-j3PcWJEJgBuk1bYervdSi1iS+xT5pu/rfFw3QzI+VFs=";
+  };
+
+  nativeBuildInputs = [
+    qmake
+    pkg-config
+    wrapQtAppsHook
+  ];
+
+  buildInputs = [
+    protobuf
+  ];
+
+  sourceRoot = "source/src";
+
+  meta = with lib; {
+    description = ''
+      Privacy focused messenger that doesn't trust anyone with your identity,
+      your contact list, or your communications
+    '';
+    homepage = "https://github.com/Speek-App/Speek";
+    license = licenses.gpl3Only;
+    maintainers = with maintainers; [ onny ];
+  };
+
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 3f7b1251e0a5..2c63daf8f6eb 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -10438,6 +10438,8 @@ with pkgs;
     jdk = jdk11;
   };
 
+  speek = libsForQt5.callPackage ../applications/networking/instant-messengers/speek { };
+
   spglib = callPackage ../development/libraries/spglib {
     inherit (llvmPackages) openmp;
   };
