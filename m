From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] ansible: default to ansible_2_10
Date: Sat, 10 Oct 2020 14:04:13 +0000
Message-ID: <100147.patch.3530dc205edb@nixpkgs.nixlore.dev>
In-Reply-To: <100147@nixpkgs.nixlore.dev>
References: <100147@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/100147/commits/3530dc205edb91ea71ce0d012f13c7e43d47d6df
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/admin/ansible/default.nix | 19 ++++++++-----------
 1 file changed, 8 insertions(+), 11 deletions(-)

diff --git a/pkgs/tools/admin/ansible/default.nix b/pkgs/tools/admin/ansible/default.nix
index 58b2852baca3..c4cb897c6865 100644
--- a/pkgs/tools/admin/ansible/default.nix
+++ b/pkgs/tools/admin/ansible/default.nix
@@ -5,22 +5,19 @@ rec {
 
   # The python module stays at v2.9.x until the related package set has caught up. Therefore v2.10 gets an override
   # for now.
-  ansible_2_10 = python3Packages.toPythonApplication (python3Packages.ansible.overridePythonAttrs (old: rec {
+  ansible_2_10 = python3Packages.toPythonApplication python3Packages.ansible-base;
+
+  ansible_2_9 = python3Packages.toPythonApplication (python3Packages.ansible-base.overridePythonAttrs (old: rec {
     pname = "ansible";
-    version = "2.10.0";
+    version = "2.9.14";
 
-    # TODO: migrate to fetchurl, when release becomes available on releases.ansible.com
-    src = fetchFromGitHub {
-      owner = pname;
-      repo = pname;
-      rev = "v${version}";
-      sha256 = "0k9rs5ajx0chaq0xr1cj4x7fr5n8kd4y856miss6k01iv2m7yx42";
+    src = fetchurl {
+      url = "https://releases.ansible.com/ansible/${pname}-${version}.tar.gz";
+      sha256 = "1dbgzj5m6wx0jdjqbsz8n58jirlbjylfy94izngdvjgh10z1irzg";
     };
   }));
 
-  ansible_2_9 = python3Packages.toPythonApplication python3Packages.ansible;
-
-  ansible_2_8 = python3Packages.toPythonApplication (python3Packages.ansible.overridePythonAttrs (old: rec {
+  ansible_2_8 = python3Packages.toPythonApplication (python3Packages.ansible-base.overridePythonAttrs (old: rec {
     pname = "ansible";
     version = "2.8.14";
 
