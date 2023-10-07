From: "Miao, ZhiCheng" <zhicheng.miao@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] libre-graph-api-cpp-qt-client: refactor
Date: Sat, 07 Oct 2023 21:24:30 +0000
Message-ID: <259634.patch.d0b83ae0fa3b@nixpkgs.nixlore.dev>
In-Reply-To: <259634@nixpkgs.nixlore.dev>
References: <259634@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/259634/commits/d0b83ae0fa3b6bc30f1ba9557e5ec8f501ff8e71
X-GitHub-Login: hellwolf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- move to pkgs/by-name
---
 .../libre-graph-api-cpp-qt-client.nix         | 35 -------------------
 .../libre-graph-api-cpp-qt-client/package.nix | 33 +++++++++++++++++
 2 files changed, 33 insertions(+), 35 deletions(-)
 delete mode 100644 pkgs/applications/networking/owncloud-client/libre-graph-api-cpp-qt-client.nix
 create mode 100644 pkgs/by-name/li/libre-graph-api-cpp-qt-client/package.nix

diff --git a/pkgs/applications/networking/owncloud-client/libre-graph-api-cpp-qt-client.nix b/pkgs/applications/networking/owncloud-client/libre-graph-api-cpp-qt-client.nix
deleted file mode 100644
index 31412e72ec98..000000000000
--- a/pkgs/applications/networking/owncloud-client/libre-graph-api-cpp-qt-client.nix
+++ /dev/null
@@ -1,35 +0,0 @@
-{ lib
-, stdenv
-, fetchFromGitHub
-, cmake
-, qtbase
-, wrapQtAppsHook
-}:
-
-stdenv.mkDerivation rec {
-  pname = "libre-graph-api-cpp-qt-client";
-  version = "1.0.4";
-
-  src = fetchFromGitHub {
-    owner = "owncloud";
-    repo = pname;
-    rev = "refs/tags/v${version}";
-    hash = "sha256-wbdamPi2XSLWeprrYZtBUDH1A2gdp6/5geFZv+ZqSWk=";
-  };
-
-  sourceRoot = "${src.name}/client";
-
-  nativeBuildInputs = [ cmake wrapQtAppsHook ];
-  buildInputs = [ qtbase ];
-
-  cmakeFlags = [  ];
-
-  meta = with lib; {
-    description = "C++ Qt API for Libre Graph, a free API for cloud collaboration inspired by the MS Graph API";
-    homepage = "https://owncloud.org";
-    maintainers = with maintainers; [ qknight hellwolf ];
-    platforms = platforms.unix;
-    license = licenses.asl20;
-    changelog = "https://github.com/owncloud/libre-graph-api-cpp-qt-client/releases/tag/v${version}";
-  };
-}
diff --git a/pkgs/by-name/li/libre-graph-api-cpp-qt-client/package.nix b/pkgs/by-name/li/libre-graph-api-cpp-qt-client/package.nix
new file mode 100644
index 000000000000..5fc90574d40f
--- /dev/null
+++ b/pkgs/by-name/li/libre-graph-api-cpp-qt-client/package.nix
@@ -0,0 +1,33 @@
+{ lib
+, stdenv
+, fetchFromGitHub
+, cmake
+, qt6
+}:
+
+stdenv.mkDerivation rec {
+  pname = "libre-graph-api-cpp-qt-client";
+  version = "1.0.4";
+
+  src = fetchFromGitHub {
+    owner = "owncloud";
+    repo = pname;
+    rev = "refs/tags/v${version}";
+    hash = "sha256-wbdamPi2XSLWeprrYZtBUDH1A2gdp6/5geFZv+ZqSWk=";
+  };
+
+  sourceRoot = "${src.name}/client";
+
+  nativeBuildInputs = [ cmake ];
+  buildInputs = [ qt6.qtbase ];
+  dontWrapQtApps = true;
+
+  meta = with lib; {
+    description = "C++ Qt API for Libre Graph, a free API for cloud collaboration inspired by the MS Graph API";
+    homepage = "https://owncloud.org";
+    maintainers = with maintainers; [ hellwolf ];
+    platforms = platforms.unix;
+    license = licenses.asl20;
+    changelog = "https://github.com/owncloud/libre-graph-api-cpp-qt-client/releases/tag/v${version}";
+  };
+}
