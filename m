From: "Robert Scott" <code@humanleg.org.uk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] inetutils: add patch for CVE-2021-40491
Date: Sat, 04 Sep 2021 21:04:01 +0000
Message-ID: <136724.patch.67cacbf02e02@nixpkgs.nixlore.dev>
In-Reply-To: <136724@nixpkgs.nixlore.dev>
References: <136724@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/136724/commits/67cacbf02e02315004f43ede8afca802160d684b
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/networking/inetutils/default.nix | 8 +++++++-
 1 file changed, 7 insertions(+), 1 deletion(-)

diff --git a/pkgs/tools/networking/inetutils/default.nix b/pkgs/tools/networking/inetutils/default.nix
index 285031aaca52..317be059d6ab 100644
--- a/pkgs/tools/networking/inetutils/default.nix
+++ b/pkgs/tools/networking/inetutils/default.nix
@@ -1,4 +1,4 @@
-{ stdenv, lib, fetchurl, ncurses, perl, help2man
+{ stdenv, lib, fetchurl, fetchpatch, ncurses, perl, help2man
 , apparmorRulesFromClosure
 }:
 
@@ -13,6 +13,12 @@ stdenv.mkDerivation rec {
   outputs = ["out" "apparmor"];
 
   patches = [
+    (fetchpatch {
+      name = "CVE-2021-40491.patch";
+      url = "https://git.savannah.gnu.org/cgit/inetutils.git/patch/?id=58cb043b190fd04effdaea7c9403416b436e50dd";
+      excludes = [ "NEWS" ];
+      sha256 = "0001ij7493x14f05zfjk11x1x0363sbbxh08nnfv226pmbaxzbkn";
+    })
     ./whois-Update-Canadian-TLD-server.patch
     ./service-name.patch
     # https://git.congatec.com/yocto/meta-openembedded/commit/3402bfac6b595c622e4590a8ff5eaaa854e2a2a3
