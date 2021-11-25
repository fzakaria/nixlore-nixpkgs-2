From: "Dominique Martinet" <asmadeus@codewreck.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] systemd: backport pid1 crash fix
Date: Thu, 25 Nov 2021 11:31:24 +0000
Message-ID: <147354.patch.cb8ebbc9b115@nixpkgs.nixlore.dev>
In-Reply-To: <147354@nixpkgs.nixlore.dev>
References: <147354@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/147354/commits/cb8ebbc9b115d4a8de0d931015067a2d243c57aa
X-GitHub-Login: martinetd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixes #147103
---
 ...by_inactive-fix-return-pointer-check.patch | 33 +++++++++++++++++++
 pkgs/os-specific/linux/systemd/default.nix    |  4 +++
 2 files changed, 37 insertions(+)
 create mode 100644 pkgs/os-specific/linux/systemd/0022-unit_is_bound_by_inactive-fix-return-pointer-check.patch

diff --git a/pkgs/os-specific/linux/systemd/0022-unit_is_bound_by_inactive-fix-return-pointer-check.patch b/pkgs/os-specific/linux/systemd/0022-unit_is_bound_by_inactive-fix-return-pointer-check.patch
new file mode 100644
index 000000000000..c7168d7cf040
--- /dev/null
+++ b/pkgs/os-specific/linux/systemd/0022-unit_is_bound_by_inactive-fix-return-pointer-check.patch
@@ -0,0 +1,33 @@
+From b0b4622a8917cf86bcbee881b8b68aeea166ecbb Mon Sep 17 00:00:00 2001
+From: Dominique Martinet <asmadeus@codewreck.org>
+Date: Wed, 24 Nov 2021 22:27:22 +0900
+Subject: [PATCH] unit_is_bound_by_inactive: fix return pointer check
+
+*ret_culprit should be set if ret_culprit has been passed a non-null value,
+checking the previous *ret_culprit value does not make sense.
+
+This would cause the culprit to not properly be assigned, leading to
+pid1 crash when a unit could not be stopped.
+
+Fixes: #21476
+(cherry picked from commit 3da361064bf550d1818c7cd800a514326058e5f2)
+---
+ src/core/unit.c | 2 +-
+ 1 file changed, 1 insertion(+), 1 deletion(-)
+
+diff --git a/src/core/unit.c b/src/core/unit.c
+index 69ed43578e34..b0a8e7bc3d1d 100644
+--- a/src/core/unit.c
++++ b/src/core/unit.c
+@@ -2125,7 +2125,7 @@ bool unit_is_bound_by_inactive(Unit *u, Unit **ret_culprit) {
+                         continue;
+ 
+                 if (UNIT_IS_INACTIVE_OR_FAILED(unit_active_state(other))) {
+-                        if (*ret_culprit)
++                        if (ret_culprit)
+                                 *ret_culprit = other;
+ 
+                         return true;
+-- 
+2.31.1
+
diff --git a/pkgs/os-specific/linux/systemd/default.nix b/pkgs/os-specific/linux/systemd/default.nix
index aa106ca1abaa..3d2af8046694 100644
--- a/pkgs/os-specific/linux/systemd/default.nix
+++ b/pkgs/os-specific/linux/systemd/default.nix
@@ -172,6 +172,10 @@ stdenv.mkDerivation {
     # systemd-stable
     ./0020-sd-boot-Unify-error-handling.patch
     ./0021-sd-boot-Rework-console-input-handling.patch
+
+    # Fix pid1 segfault encountered on nixos-rebuild switch
+    # https://github.com/systemd/systemd/issues/21476
+    ./0022-unit_is_bound_by_inactive-fix-return-pointer-check.patch
   ] ++ lib.optional stdenv.hostPlatform.isMusl (let
     oe-core = fetchzip {
       url = "https://git.openembedded.org/openembedded-core/snapshot/openembedded-core-14c6e5a4b72d0e4665279158a0740dd1dc21f72f.tar.bz2";
