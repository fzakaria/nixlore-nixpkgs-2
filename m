From: "Sergei Trofimovich" <slyich@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ell: backport test fixes on kernel without AF_ALG
Date: Tue, 31 Aug 2021 18:33:54 +0000
Message-ID: <136324.patch.935867102024@nixpkgs.nixlore.dev>
In-Reply-To: <136324@nixpkgs.nixlore.dev>
References: <136324@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/136324/commits/935867102024da8dd705224532bf350fa561b798
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/os-specific/linux/ell/default.nix | 13 +++++++++++++
 1 file changed, 13 insertions(+)

diff --git a/pkgs/os-specific/linux/ell/default.nix b/pkgs/os-specific/linux/ell/default.nix
index 7cc28e7f314f..779f7380f9c7 100644
--- a/pkgs/os-specific/linux/ell/default.nix
+++ b/pkgs/os-specific/linux/ell/default.nix
@@ -1,5 +1,6 @@
 { lib, stdenv
 , fetchgit
+, fetchpatch
 , autoreconfHook
 , pkg-config
 , dbus
@@ -16,6 +17,18 @@ stdenv.mkDerivation rec {
     rev = version;
     sha256 = "sha256-GgQhSzVqGCpljWewtevCc9rpkks7devRNp5TN+5JNN4=";
   };
+  patches = [
+    (fetchpatch {
+      name = "fix-test-cipher-without-AF_ALG-kernel.patch";
+      url = "https://git.kernel.org/pub/scm/libs/ell/ell.git/patch/?id=6b18c5d0128fbb8cea19a4622429a75ed992ba69";
+      sha256 = "sha256-yg8RtQ26V+pr44MH7JN2GypFiHmEbdF5AeJabqRAVZw=";
+    })
+    (fetchpatch {
+      name = "fix-test-uuid-without-AF_ALG-kernel.patch";
+      url = "https://git.kernel.org/pub/scm/libs/ell/ell.git/patch/?id=093c8122c7aa3543c89fa8f5056660903ad241d1";
+      sha256 = "sha256-iShbf3lhFES537deCk21FixN+uzJUGXB31JukTHH6zk=";
+    })
+  ];
 
   nativeBuildInputs = [
     pkg-config
