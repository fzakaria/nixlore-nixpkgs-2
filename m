From: "Robert Scott" <code@humanleg.org.uk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] libressl_3_2: add patch for CVE-2022-0778
Date: Sat, 19 Mar 2022 18:45:27 +0000
Message-ID: <164881.patch.4c0f32eb3011@nixpkgs.nixlore.dev>
In-Reply-To: <164881@nixpkgs.nixlore.dev>
References: <164881@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/164881/commits/4c0f32eb30112f98c1d2a8843ad57aaad177ee23
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../libressl/3.2-CVE-2022-0778.patch          | 43 +++++++++++++++++++
 .../libraries/libressl/default.nix            |  3 ++
 2 files changed, 46 insertions(+)
 create mode 100644 pkgs/development/libraries/libressl/3.2-CVE-2022-0778.patch

diff --git a/pkgs/development/libraries/libressl/3.2-CVE-2022-0778.patch b/pkgs/development/libraries/libressl/3.2-CVE-2022-0778.patch
new file mode 100644
index 000000000000..e03d8b51f725
--- /dev/null
+++ b/pkgs/development/libraries/libressl/3.2-CVE-2022-0778.patch
@@ -0,0 +1,43 @@
+Upstream https://github.com/libressl-portable/portable/blob/3a4ec28b238edf9d85759b7a3d78fd85e4d5aaef/patches/bn_sqrt.patch
+with filenames adjusted to apply to the release tarball. taken from
+libressl's own patching mechanism, but that appears to operate when
+building the release tarball, and we're isomg the pre-built tarballs.
+
+--- a/crypto/bn/bn_sqrt.c	Fri Feb 18 16:30:39 2022
++++ b/crypto/bn/bn_sqrt.c	Sat Mar 12 11:23:53 2022
+@@ -351,21 +351,22 @@
+ 			goto vrfy;
+ 		}
+ 
+-
+-		/* find smallest  i  such that  b^(2^i) = 1 */
+-		i = 1;
+-		if (!BN_mod_sqr(t, b, p, ctx))
+-			goto end;
+-		while (!BN_is_one(t)) {
+-			i++;
+-			if (i == e) {
+-				BNerror(BN_R_NOT_A_SQUARE);
+-				goto end;
++		/* Find the smallest i with 0 < i < e such that b^(2^i) = 1. */
++		for (i = 1; i < e; i++) {
++			if (i == 1) {
++				if (!BN_mod_sqr(t, b, p, ctx))
++					goto end;
++			} else {
++				if (!BN_mod_sqr(t, t, p, ctx))
++					goto end;
+ 			}
+-			if (!BN_mod_mul(t, t, t, p, ctx))
+-				goto end;
++			if (BN_is_one(t))
++				break;
+ 		}
+-
++		if (i >= e) {
++			BNerror(BN_R_NOT_A_SQUARE);
++			goto end;
++		}
+ 
+ 		/* t := y^2^(e - i - 1) */
+ 		if (!BN_copy(t, y))
diff --git a/pkgs/development/libraries/libressl/default.nix b/pkgs/development/libraries/libressl/default.nix
index 0d01eeb81f1a..db300f1007b8 100644
--- a/pkgs/development/libraries/libressl/default.nix
+++ b/pkgs/development/libraries/libressl/default.nix
@@ -89,6 +89,9 @@ in {
   libressl_3_2 = generic {
     version = "3.2.7";
     sha256 = "112bjfrwwqlk0lak7fmfhcls18ydf62cp7gxghf4gklpfl1zyckw";
+    patches = [
+      ./3.2-CVE-2022-0778.patch
+    ];
   };
   libressl_3_4 = generic {
     version = "3.4.1";
