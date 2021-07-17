From: "(cdep)illabout" <cdep.illabout@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 9/9] release-haskell: fix comment on pkgsMusl.haskellPackages
Date: Sat, 17 Jul 2021 09:31:45 +0000
Message-ID: <130441.patch.95cd2f7a1f7c@nixpkgs.nixlore.dev>
In-Reply-To: <130441@nixpkgs.nixlore.dev>
References: <130441@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/130441/commits/95cd2f7a1f7cedaf4fe9b64a9fca8c10afae75b2
X-GitHub-Login: cdepillabout
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/release-haskell.nix | 10 ++++++++--
 1 file changed, 8 insertions(+), 2 deletions(-)

diff --git a/pkgs/top-level/release-haskell.nix b/pkgs/top-level/release-haskell.nix
index 636f0f2b15ec..5173ec6cb361 100644
--- a/pkgs/top-level/release-haskell.nix
+++ b/pkgs/top-level/release-haskell.nix
@@ -258,8 +258,14 @@ let
       pkgsMusl.haskellPackages =
         removePlatforms
           [
-            "aarch64-linux" # aarch64 does not appear to be supported
-            "x86_64-darwin" # musl only supports linux
+            # pkgsMusl is compiled natively with musl.  It is not
+            # cross-compiled (unlike pkgsStatic).  We can only
+            # natively bootstrap GHC with musl on x86_64-linux because
+            # upstream doesn't provide a musl bindist for aarch64.
+            "aarch64-linux"
+
+            # musl only supports linux, not darwin.
+            "x86_64-darwin"
           ]
           {
             inherit (packagePlatforms pkgs.pkgsMusl.haskellPackages)
