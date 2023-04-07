From: "Robert Scott" <code@humanleg.org.uk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] libmicrohttpd_0_9_76: init at 0.9.76
Date: Fri, 07 Apr 2023 22:51:43 +0000
Message-ID: <225237.patch.52307f2d74fb@nixpkgs.nixlore.dev>
In-Reply-To: <225237@nixpkgs.nixlore.dev>
References: <225237@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/225237/commits/52307f2d74fb310f0047a32862f4fa82e67227e1
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/libmicrohttpd/0.9.76.nix | 10 ++++++++++
 pkgs/top-level/all-packages.nix                     |  1 +
 2 files changed, 11 insertions(+)
 create mode 100644 pkgs/development/libraries/libmicrohttpd/0.9.76.nix

diff --git a/pkgs/development/libraries/libmicrohttpd/0.9.76.nix b/pkgs/development/libraries/libmicrohttpd/0.9.76.nix
new file mode 100644
index 000000000000..724656b5f3b3
--- /dev/null
+++ b/pkgs/development/libraries/libmicrohttpd/0.9.76.nix
@@ -0,0 +1,10 @@
+{ callPackage, fetchurl }:
+
+callPackage ./generic.nix ( rec {
+  version = "0.9.76";
+
+  src = fetchurl {
+    url = "mirror://gnu/libmicrohttpd/libmicrohttpd-${version}.tar.gz";
+    sha256 = "sha256-8LFUe1pCpsD3JOjhwctc6cTDX7SV59eAuZMNNQEc60w=";
+  };
+})
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 00de72fa70b6..9afe4388fbac 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -21806,6 +21806,7 @@ with pkgs;
   libmicrohttpd_0_9_69 = callPackage ../development/libraries/libmicrohttpd/0.9.69.nix { };
   libmicrohttpd_0_9_71 = callPackage ../development/libraries/libmicrohttpd/0.9.71.nix { };
   libmicrohttpd_0_9_72 = callPackage ../development/libraries/libmicrohttpd/0.9.72.nix { };
+  libmicrohttpd_0_9_76 = callPackage ../development/libraries/libmicrohttpd/0.9.76.nix { };
   libmicrohttpd = libmicrohttpd_0_9_71;
 
   libmikmod = callPackage ../development/libraries/libmikmod {
