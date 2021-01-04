From: "OPNA2608" <christoph.neidahl@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 02/34] glog: Add patch for pkg-config file generation
Date: Mon, 04 Jan 2021 02:49:16 +0000
Message-ID: <108366.patch.3a6b05a3fd1d@nixpkgs.nixlore.dev>
In-Reply-To: <108366@nixpkgs.nixlore.dev>
References: <108366@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108366/commits/3a6b05a3fd1dfb56dcc827df95a98420e3542515
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/glog/default.nix | 9 ++++++++-
 1 file changed, 8 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/libraries/glog/default.nix b/pkgs/development/libraries/glog/default.nix
index aa846e41d550..f1e909f0feb0 100644
--- a/pkgs/development/libraries/glog/default.nix
+++ b/pkgs/development/libraries/glog/default.nix
@@ -11,7 +11,14 @@ stdenv.mkDerivation rec {
     sha256 = "1xd3maiipfbxmhc9rrblc5x52nxvkwxp14npg31y5njqvkvzax9b";
   };
 
-  patches = lib.optionals stdenv.hostPlatform.isMusl [
+  patches = [
+    # TODO: Remove when version > 0.4.0
+    (fetchpatch {
+      name = "glog-Add_pkg-config_file.patch";
+      url = "https://github.com/google/glog/commit/82d0860b76cf7a35d6911fecdccae15a4296cfd2.patch";
+      sha256 = "1nabfhih1h30ligzyr8aykva34zsajrqcngflsprmja8sj7y4dnz";
+    })
+  ] ++ lib.optionals stdenv.hostPlatform.isMusl [
     # TODO: Remove at next release that includes this commit.
     (fetchpatch {
       name = "glog-Fix-symbolize_unittest-for-musl-builds.patch";
