From: "Yorick van Pelt" <yorick@yorickvanpelt.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/7] libmicrohttpd_0_9_69: init at 0.9.69
Date: Sun, 09 Oct 2022 10:54:23 +0000
Message-ID: <195217.patch.fe2d699e4131@nixpkgs.nixlore.dev>
In-Reply-To: <195217@nixpkgs.nixlore.dev>
References: <195217@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/195217/commits/fe2d699e41317beadb4b075f8d1bb40309fe1a0d
X-GitHub-Login: yorickvP
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/libmicrohttpd/0.9.69.nix | 10 ++++++++++
 pkgs/top-level/all-packages.nix                     |  1 +
 2 files changed, 11 insertions(+)
 create mode 100644 pkgs/development/libraries/libmicrohttpd/0.9.69.nix

diff --git a/pkgs/development/libraries/libmicrohttpd/0.9.69.nix b/pkgs/development/libraries/libmicrohttpd/0.9.69.nix
new file mode 100644
index 000000000000..866658c224f3
--- /dev/null
+++ b/pkgs/development/libraries/libmicrohttpd/0.9.69.nix
@@ -0,0 +1,10 @@
+{ callPackage, fetchurl }:
+
+callPackage ./generic.nix ( rec {
+  version = "0.9.69";
+
+  src = fetchurl {
+    url = "mirror://gnu/libmicrohttpd/libmicrohttpd-${version}.tar.gz";
+    sha256 = "sha256-+5trFIt4dJPmN9MINYhxHmXLy3JvoCzuLNVDxd4n434=";
+  };
+})
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index f3cdbf696c65..01d5af044c91 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -20216,6 +20216,7 @@ with pkgs;
 
   libmemcached = callPackage ../development/libraries/libmemcached { };
 
+  libmicrohttpd_0_9_69 = callPackage ../development/libraries/libmicrohttpd/0.9.69.nix { };
   libmicrohttpd_0_9_70 = callPackage ../development/libraries/libmicrohttpd/0.9.70.nix { };
   libmicrohttpd_0_9_71 = callPackage ../development/libraries/libmicrohttpd/0.9.71.nix { };
   libmicrohttpd_0_9_72 = callPackage ../development/libraries/libmicrohttpd/0.9.72.nix { };
