From: "Jan Tojnar" <jtojnar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] xiphos: drop lucene
Date: Sat, 15 Jan 2022 04:32:19 +0000
Message-ID: <155068.patch.7cf24465b2e9@nixpkgs.nixlore.dev>
In-Reply-To: <155068@nixpkgs.nixlore.dev>
References: <155068@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/155068/commits/7cf24465b2e971b2e7ea797a9654ad0205213765
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is supposedly not used since 4.1.0 according to its release notes
https://github.com/crosswire/xiphos/releases/tag/4.1.0
but I do not see a commit removing it and lucene is still mentioned
throughout the interface.

But there is no closure change.
---
 pkgs/applications/misc/xiphos/default.nix | 3 ---
 1 file changed, 3 deletions(-)

diff --git a/pkgs/applications/misc/xiphos/default.nix b/pkgs/applications/misc/xiphos/default.nix
index 5308e8ddad8a..38349777edba 100644
--- a/pkgs/applications/misc/xiphos/default.nix
+++ b/pkgs/applications/misc/xiphos/default.nix
@@ -6,7 +6,6 @@
 , at-spi2-core
 , biblesync
 , brotli
-, clucene_core
 , cmake
 , dbus
 , dbus-glib
@@ -85,7 +84,6 @@ stdenv.mkDerivation rec {
     at-spi2-core
     biblesync
     brotli
-    clucene_core
     dbus
     dbus-glib
     docbook2x
@@ -132,7 +130,6 @@ stdenv.mkDerivation rec {
     # The build script won't continue without the version saved locally.
     echo "${version}" > cmake/source_version.txt
 
-    export CLUCENE_HOME=${clucene_core};
     export SWORD_HOME=${sword};
   '';
 
