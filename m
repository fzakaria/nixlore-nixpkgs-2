From: "Tim Steinbach" <tim@nequissimus.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] rtl88x2bu: 2020-05-19 -> 2020-08-20
Date: Mon, 05 Oct 2020 20:12:23 +0000
Message-ID: <99655.patch.761ada953a07@nixpkgs.nixlore.dev>
In-Reply-To: <99655@nixpkgs.nixlore.dev>
References: <99655@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/99655/commits/761ada953a0757c9c1735b2d3adb0c263c6491f6
X-GitHub-Login: NeQuissimus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/os-specific/linux/rtl88x2bu/default.nix | 16 ++++++++++++----
 1 file changed, 12 insertions(+), 4 deletions(-)

diff --git a/pkgs/os-specific/linux/rtl88x2bu/default.nix b/pkgs/os-specific/linux/rtl88x2bu/default.nix
index 3d461d525567..c2b5eb1cdb4c 100644
--- a/pkgs/os-specific/linux/rtl88x2bu/default.nix
+++ b/pkgs/os-specific/linux/rtl88x2bu/default.nix
@@ -1,16 +1,24 @@
-{ stdenv, fetchFromGitHub, kernel, bc }:
+{ stdenv, fetchFromGitHub, fetchpatch, kernel, bc }:
 
 stdenv.mkDerivation rec {
   name = "rtl88x2bu-${kernel.version}-${version}";
-  version = "unstable-2020-05-19";
+  version = "unstable-2020-08-20";
 
   src = fetchFromGitHub {
     owner = "cilynx";
     repo = "rtl88x2BU";
-    rev = "0f159d7cd937a12b818121cb1f1c4910bd1adc72";
-    sha256 = "0flqnvzfdb4wsiiqv9vf5gfwd5fgpjvhs9zhqknnv1cmp8msgw6y";
+    rev = "a1c53f43fb9995fbe3ad26567079d6384626d350";
+    sha256 = "1cby66jg511zxs1i535mflafhryla9764mnrzacxppimxpancv3s";
   };
 
+  patches = [
+    # https://github.com/cilynx/rtl88x2bu/pull/58
+    (fetchpatch {
+      url = "https://github.com/cilynx/rtl88x2bu/pull/58.patch";
+      sha256 = "0md9cv61nx85pk3v60y9wviyb9fgj54q9m26wiv3dc7smr70h8l6";
+    })
+  ];
+
   hardeningDisable = [ "pic" ];
 
   nativeBuildInputs = [ bc ];
