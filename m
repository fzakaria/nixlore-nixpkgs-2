From: "OPNA2608" <christoph.neidahl@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 05/34] process-cpp: init at unstable 2018-04-18
Date: Mon, 04 Jan 2021 02:49:19 +0000
Message-ID: <108366.patch.357617a4001f@nixpkgs.nixlore.dev>
In-Reply-To: <108366@nixpkgs.nixlore.dev>
References: <108366@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108366/commits/357617a4001fb72b6ded6469cd663183f642012e
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../libraries/process-cpp/default.nix         | 35 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  4 +++
 2 files changed, 39 insertions(+)
 create mode 100644 pkgs/development/libraries/process-cpp/default.nix

diff --git a/pkgs/development/libraries/process-cpp/default.nix b/pkgs/development/libraries/process-cpp/default.nix
new file mode 100644
index 000000000000..09ca5cd17912
--- /dev/null
+++ b/pkgs/development/libraries/process-cpp/default.nix
@@ -0,0 +1,35 @@
+{ stdenv, fetchFromGitHub
+, cmake, cmake-extras, properties-cpp
+, boost
+}:
+
+stdenv.mkDerivation rec {
+  pname = "process-cpp-unstable";
+  version = "2018-04-18";
+
+  src = fetchFromGitHub {
+    owner = "ubports";
+    repo = "process-cpp";
+    rev = "8b141209fd7f2de74a039e495357500a59c93487";
+    sha256 = "0m02yzba7wbif563p4267wbgw8j6n4z9jjkf08h8zcsg7x7kbn17";
+  };
+
+  postPatch = ''
+    substituteInPlace tests/CMakeLists.txt \
+      --replace '$''\{GMOCK_LIBRARIES}' '$''\{GTEST_BOTH_LIBRARIES} $''\{GMOCK_LIBRARIES}'
+  '';
+
+  nativeBuildInputs = [ cmake cmake-extras properties-cpp ];
+
+  buildInputs = [ boost ];
+
+  outputs = [ "out" "dev" "doc" ];
+
+  meta = with stdenv.lib; {
+    description = "A simple convenience library for handling processes in C++11";
+    homepage = "https://launchpad.net/process-cpp";
+    license = with licenses; [ gpl3Only lgpl3Only ];
+    maintainers = with maintainers; [ OPNA2608 ];
+    platforms = platforms.linux;
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index dea0dc293fb5..e4d2f721c7b7 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -23803,6 +23803,10 @@ in
 
   qiv = callPackage ../applications/graphics/qiv { };
 
+  process-cpp = callPackage ../development/libraries/process-cpp {
+    inherit (lomiri) cmake-extras;
+  };
+
   processing = callPackage ../applications/graphics/processing {
     jdk = oraclejdk8;
   };
