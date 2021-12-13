From: "Konrad Borowski" <konrad.borowski@kontomatik.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] metabase: add passthru tests
Date: Mon, 13 Dec 2021 20:11:26 +0000
Message-ID: <150592.patch.847f0a33a635@nixpkgs.nixlore.dev>
In-Reply-To: <150592@nixpkgs.nixlore.dev>
References: <150592@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/150592/commits/847f0a33a635c886ec9cd5b26bf85f1af08e788a
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 9eee84f9f067195c9901326f30f39bc0c0b680a2)
(cherry picked from commit c5cece7d8b4ba5ab96f0b9794f06c6b28dec31df)
---
 pkgs/servers/metabase/default.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/servers/metabase/default.nix b/pkgs/servers/metabase/default.nix
index f0b0207348bf..55a2fbacf01b 100644
--- a/pkgs/servers/metabase/default.nix
+++ b/pkgs/servers/metabase/default.nix
@@ -1,4 +1,4 @@
-{ lib, stdenv, fetchurl, makeWrapper, jdk11 }:
+{ lib, stdenv, fetchurl, makeWrapper, jdk11, nixosTests }:
 
 stdenv.mkDerivation rec {
   pname = "metabase";
@@ -24,4 +24,7 @@ stdenv.mkDerivation rec {
     platforms   = platforms.all;
     maintainers = with maintainers; [ schneefux thoughtpolice mmahut ];
   };
+  passthru.tests = {
+    inherit (nixosTests) metabase;
+  };
 }
