From: "jamiesteven" <jamies@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] most: 5.1.0 -> 5.2.0 https://www.jedsoft.org/releases/most/
Date: Fri, 16 Dec 2022 20:31:11 +0000
Message-ID: <206450.patch.7422089ee58f@nixpkgs.nixlore.dev>
In-Reply-To: <206450@nixpkgs.nixlore.dev>
References: <206450@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/206450/commits/7422089ee58fcaf777a201acc550e3875a993c17
X-GitHub-Login: tacomilkshake
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Update most package version. Removed build patch as fix as been added to upstream build files by package maintainer.
---
 pkgs/tools/misc/most/default.nix | 9 ++-------
 1 file changed, 2 insertions(+), 7 deletions(-)

diff --git a/pkgs/tools/misc/most/default.nix b/pkgs/tools/misc/most/default.nix
index 2073e066ae73..6c4c29f4714d 100644
--- a/pkgs/tools/misc/most/default.nix
+++ b/pkgs/tools/misc/most/default.nix
@@ -2,18 +2,13 @@
 
 stdenv.mkDerivation rec {
   pname = "most";
-  version = "5.1.0";
+  version = "5.2.0";
 
   src = fetchurl {
     url = "https://www.jedsoft.org/releases/${pname}/${pname}-${version}.tar.gz";
-    sha256 = "008537ns659pw2aag15imwjrxj73j26aqq90h285is6kz8gmv06v";
+    sha256 = "00wrdligdipj9fx3yhn3ndlr1kr21yzj5p2hr22q7yi6z2wawmcl";
   };
 
-  patches = [
-    # Upstream patch to fix parallel build failure
-    ./parallel-make.patch
-  ];
-
   outputs = [ "out" "doc" ];
 
   makeFlags = [
