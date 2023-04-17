From: "Robert Scott" <code@humanleg.org.uk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pgadmin: add patch for CVE-2023-0241
Date: Mon, 17 Apr 2023 21:15:53 +0000
Message-ID: <226717.patch.bd226fd23114@nixpkgs.nixlore.dev>
In-Reply-To: <226717@nixpkgs.nixlore.dev>
References: <226717@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/226717/commits/bd226fd23114c90ffb0d4a45e45fee3f95a603f8
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/admin/pgadmin/default.nix | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/pkgs/tools/admin/pgadmin/default.nix b/pkgs/tools/admin/pgadmin/default.nix
index 893a1e83d745..ea9fa90bdc31 100644
--- a/pkgs/tools/admin/pgadmin/default.nix
+++ b/pkgs/tools/admin/pgadmin/default.nix
@@ -1,6 +1,7 @@
 { lib
 , python3
 , fetchurl
+, fetchpatch
 , zlib
 , mkYarnModules
 , sphinx
@@ -111,6 +112,12 @@ pythonPackages.buildPythonApplication rec {
     # Expose setup.py for later use
     ./expose-setup.py.patch
     ./CVE-2022-4223.patch
+    (fetchpatch {
+      name = "CVE-2023-0241.patch";
+      url = "https://github.com/pgadmin-org/pgadmin4/commit/8b236e7bc8238a2b90ae1524eef2ce120f53ad9d.patch";
+      excludes = [ "web/yarn.lock" ];
+      sha256 = "sha256-W1p3SlStGan1VN6/NgG6PQ0l4lweyvux23fuKBHxt7A=";
+    })
   ];
 
   postPatch = ''
