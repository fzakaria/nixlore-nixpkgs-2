From: "Edmund Wu" <fangkazuto@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gzip: set default flag through alias
Date: Tue, 02 Jun 2020 16:39:24 +0000
Message-ID: <89368.patch.0e8230427b4a@nixpkgs.nixlore.dev>
In-Reply-To: <89368@nixpkgs.nixlore.dev>
References: <89368@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/89368/commits/0e8230427b4a3255080a48130e0d6ef090cf2196
X-GitHub-Login: eadwu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/compression/gzip/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/tools/compression/gzip/default.nix b/pkgs/tools/compression/gzip/default.nix
index eb680ff8a061..7234a34e115f 100644
--- a/pkgs/tools/compression/gzip/default.nix
+++ b/pkgs/tools/compression/gzip/default.nix
@@ -30,10 +30,10 @@ stdenv.mkDerivation rec {
     }' $out/bin/*
   '';
 
-  # set GZIP env variable to "-n" to stop gzip from adding timestamps
+  # use flag "-n" to stop gzip from adding timestamps
   # to archive headers: https://github.com/NixOS/nixpkgs/issues/86348
   setupHook = writeText "setup-hook" ''
-    export GZIP="-n"
+    alias gzip="gzip -n"
   '';
 
   meta = {
