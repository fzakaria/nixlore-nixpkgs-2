From: "Robert Scott" <code@humanleg.org.uk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 03/21] ghostscript: add patches for CVE-2021-45944 & CVE-2021-45949
Date: Sun, 01 May 2022 08:37:16 +0000
Message-ID: <171106.patch.aade233647aa@nixpkgs.nixlore.dev>
In-Reply-To: <171106@nixpkgs.nixlore.dev>
References: <171106@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/171106/commits/aade233647aa7ecc2aa0bc6c670837683c1e2376
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/misc/ghostscript/default.nix | 10 ++++++++++
 1 file changed, 10 insertions(+)

diff --git a/pkgs/misc/ghostscript/default.nix b/pkgs/misc/ghostscript/default.nix
index 5e27e5573c58..55775a860f5a 100644
--- a/pkgs/misc/ghostscript/default.nix
+++ b/pkgs/misc/ghostscript/default.nix
@@ -47,6 +47,16 @@ stdenv.mkDerivation rec {
       name = "CVE-2021-3781.patch";
       sha256 = "FvbH7cb3ZDCbNRz9DF0kDmLdF7OWNYk90wv44pimU58=";
     })
+    (fetchpatch {
+      name = "CVE-2021-45944.patch";
+      url = "https://git.ghostscript.com/?p=ghostpdl.git;a=patch;h=7861fcad13c497728189feafb41cd57b5b50ea25";
+      sha256 = "146v70c0bdjvwffdymnjkq7c5bkwwffbzggamf59xh9lzs3p6nv4";
+    })
+    (fetchpatch {
+      name = "CVE-2021-45949.patch";
+      url = "https://git.ghostscript.com/?p=ghostpdl.git;a=patch;h=2a3129365d3bc0d4a41f107ef175920d1505d1f7";
+      sha256 = "032wbzm43n5gj1fcbqcl3v5qsdr7iqcb1dfzd7b0zp6vrcyjh8r7";
+    })
     ./urw-font-files.patch
     ./doc-no-ref.diff
   ];
