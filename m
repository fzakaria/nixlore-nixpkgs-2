From: "Yorick van Pelt" <yorick@yorickvanpelt.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 019/100] libmicrohttpd_0_9_69: init at 0.9.69
Date: Mon, 31 Oct 2022 17:59:19 +0000
Message-ID: <198814.patch.04fb7f410472@nixpkgs.nixlore.dev>
In-Reply-To: <198814@nixpkgs.nixlore.dev>
References: <198814@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/198814/commits/04fb7f410472a9760e75c92a3c001f3cc1a2e96f
X-GitHub-Login: matklad
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit fe2d699e41317beadb4b075f8d1bb40309fe1a0d)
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
index cf1d8b27343d..48ef159c6531 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -19030,6 +19030,7 @@ with pkgs;
 
   libmemcached = callPackage ../development/libraries/libmemcached { };
 
+  libmicrohttpd_0_9_69 = callPackage ../development/libraries/libmicrohttpd/0.9.69.nix { };
   libmicrohttpd_0_9_70 = callPackage ../development/libraries/libmicrohttpd/0.9.70.nix { };
   libmicrohttpd_0_9_71 = callPackage ../development/libraries/libmicrohttpd/0.9.71.nix { };
   libmicrohttpd_0_9_72 = callPackage ../development/libraries/libmicrohttpd/0.9.72.nix { };
