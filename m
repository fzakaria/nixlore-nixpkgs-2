From: "Robert Scott" <code@humanleg.org.uk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/8] libxml2: add patches for multiple CVEs
Date: Fri, 11 Jun 2021 00:58:50 +0000
Message-ID: <126555.patch.3a001a5c653e@nixpkgs.nixlore.dev>
In-Reply-To: <126555@nixpkgs.nixlore.dev>
References: <126555@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/126555/commits/3a001a5c653e3b747ae0a954067bf0c1f02e0e07
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

CVE-2021-3516
CVE-2021-3517
CVE-2021-3518
CVE-2021-3537
CVE-2021-3541

all of which debian have handily backported/adjusted for 2.9.10
---
 .../development/libraries/libxml2/default.nix | 25 +++++++++++++++++++
 1 file changed, 25 insertions(+)

diff --git a/pkgs/development/libraries/libxml2/default.nix b/pkgs/development/libraries/libxml2/default.nix
index 594928876888..eae9095713af 100644
--- a/pkgs/development/libraries/libxml2/default.nix
+++ b/pkgs/development/libraries/libxml2/default.nix
@@ -42,6 +42,31 @@ stdenv.mkDerivation rec {
       url = "https://gitlab.gnome.org/GNOME/libxml2/commit/50f06b3efb638efb0abd95dc62dca05ae67882c2.patch";
       sha256 = "093f1ic5qfiq8nk9mc6b8p1qcs8m9hir3ardr6r5il4zi2dnjrj4";
     })
+    (fetchpatch {
+      name = "CVE-2021-3516.patch";
+      url = "https://sources.debian.org/data/main/libx/libxml2/2.9.10+dfsg-6.7/debian/patches/Fix-use-after-free-with-xmllint-html-push.patch";
+      sha256 = "0yvb8q97mpykhlwygz073j60ab46zfx81h816b7f19d2s3mfqizb";
+    })
+    (fetchpatch {
+      name = "CVE-2021-3517.patch";
+      url = "https://sources.debian.org/data/main/libx/libxml2/2.9.10+dfsg-6.7/debian/patches/Validate-UTF8-in-xmlEncodeEntities.patch";
+      sha256 = "11f2k99w8b4b42b8dbnmsv9psay76ihvsmhs6fjyvg63fq9m331g";
+    })
+    (fetchpatch {
+      name = "CVE-2021-3518.patch";
+      url = "https://sources.debian.org/data/main/libx/libxml2/2.9.10+dfsg-6.7/debian/patches/Fix-user-after-free-with-xmllint-xinclude-dropdtd.patch";
+      sha256 = "02wdiqfacxdka947x1ngaiidgqp3ra25dp9y1mb2ccs0myryl8fi";
+    })
+    (fetchpatch {
+      name = "CVE-2021-3537.patch";
+      url = "https://sources.debian.org/data/main/libx/libxml2/2.9.10+dfsg-6.7/debian/patches/Propagate-error-in-xmlParseElementChildrenContentDec.patch";
+      sha256 = "19m2m9mf8lf4afccv2nfy320kzha3wgmz5ilg8fnxgca2nqwdz37";
+    })
+    (fetchpatch {
+      name = "CVE-2021-3541.patch";
+      url = "https://sources.debian.org/data/main/libx/libxml2/2.9.10+dfsg-6.7/debian/patches/Patch-for-security-issue-CVE-2021-3541.patch";
+      sha256 = "03p8zkk4ynin0cv88g0zhxn0byjr74bc9awjyin1w6ygl47kmcdb";
+    })
     # Fix compatibility with Python 3.9.
     # https://gitlab.gnome.org/GNOME/libxml2/-/issues/149
     (fetchpatch {
