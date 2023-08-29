From: "nicoo" <nicoo@mur.at>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/7] fetchDebianPatch: add test
Date: Tue, 29 Aug 2023 22:35:47 +0000
Message-ID: <252225.patch.e4162c9e7bc7@nixpkgs.nixlore.dev>
In-Reply-To: <252225@nixpkgs.nixlore.dev>
References: <252225@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/252225/commits/e4162c9e7bc7f2a36a10e1c5e1f5ef80953d1b4b
X-GitHub-Login: nicoonoclaste
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/build-support/fetchdebianpatch/tests.nix | 11 +++++++++++
 pkgs/test/default.nix                         |  1 +
 pkgs/top-level/all-packages.nix               |  5 ++++-
 3 files changed, 16 insertions(+), 1 deletion(-)
 create mode 100644 pkgs/build-support/fetchdebianpatch/tests.nix

diff --git a/pkgs/build-support/fetchdebianpatch/tests.nix b/pkgs/build-support/fetchdebianpatch/tests.nix
new file mode 100644
index 0000000000000..2146f66ce709f
--- /dev/null
+++ b/pkgs/build-support/fetchdebianpatch/tests.nix
@@ -0,0 +1,11 @@
+{ testers, fetchDebianPatch, ... }:
+
+{
+  simple = testers.invalidateFetcherByDrvHash fetchDebianPatch {
+    pname = "pysimplesoap";
+    version = "1.16.2";
+    debianRevision = "5";
+    patch = "Add-quotes-to-SOAPAction-header-in-SoapClient";
+    hash = "sha256-xA8Wnrpr31H8wy3zHSNfezFNjUJt1HbSXn3qUMzeKc0=";
+  };
+}
diff --git a/pkgs/test/default.nix b/pkgs/test/default.nix
index b9d75c790da6a..d6fd75359fc42 100644
--- a/pkgs/test/default.nix
+++ b/pkgs/test/default.nix
@@ -35,6 +35,7 @@ with pkgs;
   fetchurl = callPackages ../build-support/fetchurl/tests.nix { };
   fetchpatch = callPackages ../build-support/fetchpatch/tests.nix { };
   fetchpatch2 = callPackages ../build-support/fetchpatch/tests.nix { fetchpatch = fetchpatch2; };
+  fetchDebianPatch = callPackages ../build-support/fetchdebianpatch/tests.nix { };
   fetchzip = callPackages ../build-support/fetchzip/tests.nix { };
   fetchgit = callPackages ../build-support/fetchgit/tests.nix { };
   fetchFirefoxAddon = callPackages ../build-support/fetchfirefoxaddon/tests.nix { };
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index e53b1fe1c65b8..72c906ec02588 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -1173,7 +1173,10 @@ with pkgs;
       tests = pkgs.tests.fetchzip;
     };
 
-  fetchDebianPatch = callPackage ../build-support/fetchdebianpatch { };
+  fetchDebianPatch = callPackage ../build-support/fetchdebianpatch { }
+    // {
+      tests = pkgs.tests.fetchDebianPatch;
+    };
 
   fetchCrate = callPackage ../build-support/rust/fetchcrate.nix { };
 
