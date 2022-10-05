From: "Jan Stranik" <jan@stranik.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/5] libcoro: init at version 0.5
Date: Wed, 05 Oct 2022 23:42:34 +0000
Message-ID: <194669.patch.2468e64430d0@nixpkgs.nixlore.dev>
In-Reply-To: <194669@nixpkgs.nixlore.dev>
References: <194669@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/194669/commits/2468e64430d0c643632f33de657a2ed1ceab79a4
X-GitHub-Login: jstranik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

libcoro is a C++-20 coroutine library.

At moment sources are fetched from a forked repository that has patches.
When PR merged the URL will be repointed to the upstream.
---
 maintainers/maintainer-list.nix               |  6 +++
 .../development/libraries/libcoro/default.nix | 39 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  2 +
 3 files changed, 47 insertions(+)
 create mode 100644 pkgs/development/libraries/libcoro/default.nix

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index bae79f73b037..bd966b5c63e3 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -15505,4 +15505,10 @@
     github = "quasigod-io";
     githubId = 62124625;
   };
+  jstranik = {
+    email = "jan@stranik.org";
+    name = "Jan Stranik";
+    github = 1367895;
+  };
+
 }
diff --git a/pkgs/development/libraries/libcoro/default.nix b/pkgs/development/libraries/libcoro/default.nix
new file mode 100644
index 000000000000..02933221f399
--- /dev/null
+++ b/pkgs/development/libraries/libcoro/default.nix
@@ -0,0 +1,39 @@
+{ lib, stdenv
+, cmake
+, fetchFromGitHub
+, openssl
+, c-ares
+, tl-expected
+}:
+
+stdenv.mkDerivation rec {
+  pname = "libcoro";
+  version = "0.5";
+
+  src = fetchFromGitHub {
+    owner = "jstranik";
+    repo = "libcoro";
+    rev = "459692cad0bd4814e2bc655f39d406897af07a4a";
+    sha256 = "sha256-tZRCRKG8J9Ngk5x0d1eydziBW32HwmI8GIQRIzckL7Q=";
+    fetchSubmodules = true;
+    # url = "https://github.com/jbaldwin/libcoro.git";
+    # rev = "main";
+  };
+
+  outputs = [ "out" "dev" ];
+
+  nativeBuildInputs = [ cmake  ];
+
+  propagatedBuildInputs = [ c-ares openssl.dev tl-expected];
+  #buildInputs = [ openssl.dev ];
+  #patches = [ ./cmake_install.patch ];
+  #patchFlags = [ "-p2" ];
+
+  meta = with lib; {
+    homepage = "https://github.com/jbaldwin/libcoro";
+    description = "A C++20 coroutine library";
+    license = licenses.asl20;
+    platforms = platforms.all;
+    maintainers = with maintainers; [ jstranik ];
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 0cc34e2a7f4f..7d6b1dc56516 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -20704,6 +20704,8 @@ with pkgs;
 
   libzip = callPackage ../development/libraries/libzip { };
 
+  libcoro = callPackage ../development/libraries/libcoro { };
+
   libzdb = callPackage ../development/libraries/libzdb { };
 
   libwacom = callPackage ../development/libraries/libwacom { };
