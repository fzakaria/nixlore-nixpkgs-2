From: "Tristan Gosselin-Hane" <starcraft66@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] tree: fix build on darwin/others
Date: Sun, 14 Nov 2021 16:23:27 +0000
Message-ID: <145953.patch.dc7682574256@nixpkgs.nixlore.dev>
In-Reply-To: <145953@nixpkgs.nixlore.dev>
References: <145953@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/145953/commits/dc7682574256909976b72dd4967946eedfc91fd7
X-GitHub-Login: starcraft66
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/system/tree/default.nix | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/pkgs/tools/system/tree/default.nix b/pkgs/tools/system/tree/default.nix
index 78341e968184..03ffee077d9f 100644
--- a/pkgs/tools/system/tree/default.nix
+++ b/pkgs/tools/system/tree/default.nix
@@ -30,13 +30,15 @@ stdenv.mkDerivation rec {
 
   preConfigure = ''
     sed -i Makefile -e 's|^OBJS=|OBJS=$(EXTRA_OBJS) |'
-    makeFlagsArray+=("CC=$CC")
+    makeFlagsArray+=(
+      ${systemFlags}
+      "CC=$CC"
+    )
   '';
 
   makeFlags = [
     "prefix=${placeholder "out"}"
     "MANDIR=${placeholder "out"}/share/man/man1"
-    systemFlags
   ];
 
   meta = with lib; {
