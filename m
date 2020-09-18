From: "Doron Behar" <doron.behar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/5] libmodulemd: temporarily Comment out glib.devdoc patch
Date: Fri, 18 Sep 2020 13:21:15 +0000
Message-ID: <98216.patch.789dca59a3ba@nixpkgs.nixlore.dev>
In-Reply-To: <98216@nixpkgs.nixlore.dev>
References: <98216@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/98216/commits/789dca59a3ba32b1207023476c3c94e601bd194d
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/libmodulemd/default.nix | 9 +++++----
 1 file changed, 5 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/libraries/libmodulemd/default.nix b/pkgs/development/libraries/libmodulemd/default.nix
index f79bc104fc8b..e208c64330d4 100644
--- a/pkgs/development/libraries/libmodulemd/default.nix
+++ b/pkgs/development/libraries/libmodulemd/default.nix
@@ -32,10 +32,11 @@ stdenv.mkDerivation rec {
 
   patches = [
     # Use proper glib devdoc path.
-    (substituteAll {
-      src = ./glib-devdoc.patch;
-      glib_devdoc = glib.devdoc;
-    })
+    # TODO: We don't compile anymore glib's docs.
+    # (substituteAll {
+      # src = ./glib-devdoc.patch;
+      # glib_devdoc = glib.devdoc;
+    # })
 
     # Install pygobject overrides to our prefix instead of python3 one.
     # https://github.com/fedora-modularity/libmodulemd/pull/469
