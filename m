From: "Steven Sherry" <steven.sherry@affinityforapps.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] btop: Address initial pr review comments
Date: Fri, 24 Dec 2021 07:10:10 +0000
Message-ID: <151976.patch.aa9c18ef0757@nixpkgs.nixlore.dev>
In-Reply-To: <151976@nixpkgs.nixlore.dev>
References: <151976@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/151976/commits/aa9c18ef075796f9418d0fbc5ab8630b56df39bc
X-GitHub-Login: Steven0351
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/system/btop/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/tools/system/btop/default.nix b/pkgs/tools/system/btop/default.nix
index f51b0362ac9c..2c1534976dac 100644
--- a/pkgs/tools/system/btop/default.nix
+++ b/pkgs/tools/system/btop/default.nix
@@ -29,7 +29,7 @@ stdenv.mkDerivation rec {
     lib.optionals stdenv.isDarwin [
       frameworks.CoreFoundation
       frameworks.IOKit
-    ] ++ lib.optional (stdenv.isDarwin && !stdenv.isAarch64) (
+    ] ++ lib.optional (stdenv.isDarwin && stdenv.isx86_64) (
       # Found this explanation for needing to create a header directory for libproc.h alone.
       # https://github.com/NixOS/nixpkgs/blob/049e5e93af9bbbe06b4c40fd001a4e138ce1d677/pkgs/development/libraries/webkitgtk/default.nix#L154
       # TL;DR, the other headers in the include path for the macOS SDK is not compatible with the C++ stdlib and causes issues, so we copy
