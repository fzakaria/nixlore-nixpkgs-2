From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 04/22] ansible_2_11: init
Date: Sat, 18 Sep 2021 02:15:41 +0000
Message-ID: <138355.patch.e3bd81828be7@nixpkgs.nixlore.dev>
In-Reply-To: <138355@nixpkgs.nixlore.dev>
References: <138355@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/138355/commits/e3bd81828be7003d8f9bc7f6ffe3cb67131b56b9
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/admin/ansible/default.nix | 2 ++
 pkgs/top-level/all-packages.nix      | 3 ++-
 2 files changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/tools/admin/ansible/default.nix b/pkgs/tools/admin/ansible/default.nix
index 63ef76469599..f2a56a8ab3b5 100644
--- a/pkgs/tools/admin/ansible/default.nix
+++ b/pkgs/tools/admin/ansible/default.nix
@@ -3,6 +3,8 @@
 rec {
   ansible = ansible_2_10;
 
+  ansible_2_11 = python3Packages.toPythonApplication python3Packages.ansible-core;
+
   ansible_2_10 = python3Packages.toPythonApplication python3Packages.ansible-base;
 
   # End of support 2021/10/02, End of life 2021/12/31
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index e9d2809ba21b..376dbd1de673 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -12623,7 +12623,8 @@ in
     ansible
     ansible_2_8
     ansible_2_9
-    ansible_2_10;
+    ansible_2_10
+    ansible_2_11;
 
   ansible-lint = with python3.pkgs; toPythonApplication ansible-lint;
 
