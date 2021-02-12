From: "R. RyanTM" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] [20.09] connman: 1.38 -> 1.39
Date: Fri, 12 Feb 2021 18:23:36 +0000
Message-ID: <112931.patch.c091b804c79b@nixpkgs.nixlore.dev>
In-Reply-To: <112931@nixpkgs.nixlore.dev>
References: <112931@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/112931/commits/c091b804c79b53138698ad16067a2c62b1e8deb5
X-GitHub-Login: stefano-m
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backporting connman 1.39 because it contains important security fixes for
CVE-2021-26675 and CVE-2021-26676 which can be used to trigger a
remote (adjacent network) code execution.

Closes #112420

(cherry picked from commit 0122f51d9ed9255f25c37ec696f18069da7601b5)
---
 pkgs/tools/networking/connman/connman.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/tools/networking/connman/connman.nix b/pkgs/tools/networking/connman/connman.nix
index 512194872205..af3ae9865791 100644
--- a/pkgs/tools/networking/connman/connman.nix
+++ b/pkgs/tools/networking/connman/connman.nix
@@ -55,10 +55,10 @@ let inherit (stdenv.lib) optionals; in
 
 stdenv.mkDerivation rec {
   pname = "connman";
-  version = "1.38";
+  version = "1.39";
   src = fetchurl {
     url = "mirror://kernel/linux/network/connman/${pname}-${version}.tar.xz";
-    sha256 = "0awkqigvhwwxiapw0x6yd4whl465ka8a4al0v2pcqy9ggjlsqc6b";
+    sha256 = "sha256-n2KnFpt0kcZwof8uM1sNlmMI+y9i4oXHgRBeuQ8YGvM=";
   };
 
   buildInputs = [
