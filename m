From: "Jan Stranik" <jan@stranik.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libfrozen: init 1.1.1
Date: Sat, 15 Oct 2022 17:41:29 +0000
Message-ID: <196170.patch.310658124db7@nixpkgs.nixlore.dev>
In-Reply-To: <196170@nixpkgs.nixlore.dev>
References: <196170@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/196170/commits/310658124db7cf39e1c48590e691ef88687d30a4
X-GitHub-Login: jstranik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Packages a C++ library for constant time evaluation containers
---
 maintainers/maintainer-list.nix               |  5 ++++
 .../libraries/libfrozen/default.nix           | 26 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  2 ++
 3 files changed, 33 insertions(+)
 create mode 100644 pkgs/development/libraries/libfrozen/default.nix

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index bae79f73b037..5f17c545da63 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -15505,4 +15505,9 @@
     github = "quasigod-io";
     githubId = 62124625;
   };
+  jstranik = {
+    email = "jan@stranik.org";
+    name = "Jan Stranik";
+    githubId = 1367895;
+  };
 }
diff --git a/pkgs/development/libraries/libfrozen/default.nix b/pkgs/development/libraries/libfrozen/default.nix
new file mode 100644
index 000000000000..ec77fe2502cc
--- /dev/null
+++ b/pkgs/development/libraries/libfrozen/default.nix
@@ -0,0 +1,26 @@
+{ lib, stdenv
+, cmake
+, fetchFromGitHub
+}:
+
+stdenv.mkDerivation rec {
+  pname = "libfrozen";
+  version = "1.1.1";
+
+  src = fetchFromGitHub {
+    owner = "serge-sans-paille";
+    repo = "frozen";
+    rev = "refs/tags/${version}";
+    sha256 = "sha256-HebDTRg1+snUwu+KumrgNMt/GOWXdHM9pMgXi51eArk=";
+  };
+
+  nativeBuildInputs = [ cmake  ];
+
+  meta = with lib; {
+    homepage = "https://github.com/serge-sans-paille/frozen";
+    description = "A consteval containers library for C++";
+    license = licenses.asl20;
+    platforms = platforms.all;
+    maintainers = with maintainers; [ jstranik ];
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 0cc34e2a7f4f..c10ee8daf208 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -20704,6 +20704,8 @@ with pkgs;
 
   libzip = callPackage ../development/libraries/libzip { };
 
+  libfrozen = callPackage ../development/libraries/libfrozen { };
+
   libzdb = callPackage ../development/libraries/libzdb { };
 
   libwacom = callPackage ../development/libraries/libwacom { };
