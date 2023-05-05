From: "Robert Scott" <code@humanleg.org.uk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 004/100] pgadmin: add patch for CVE-2023-0241
Date: Fri, 05 May 2023 21:49:25 +0000
Message-ID: <230213.patch.bd226fd23114@nixpkgs.nixlore.dev>
In-Reply-To: <230213@nixpkgs.nixlore.dev>
References: <230213@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/230213/commits/bd226fd23114c90ffb0d4a45e45fee3f95a603f8
X-GitHub-Login: qbit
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
