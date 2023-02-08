From: "Jente Hidskes Ankarberg" <jente@griffin.sh>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/7] foundationdb: remove seemingly no longer needed patching of fdb_install
Date: Wed, 08 Feb 2023 16:31:54 +0000
Message-ID: <215336.patch.b9a6bd815a5f@nixpkgs.nixlore.dev>
In-Reply-To: <215336@nixpkgs.nixlore.dev>
References: <215336@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/215336/commits/b9a6bd815a5f2d8db82d0995086d7b4523b39e16
X-GitHub-Login: Hjdskes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/foundationdb/cmake.nix | 8 --------
 1 file changed, 8 deletions(-)

diff --git a/pkgs/servers/foundationdb/cmake.nix b/pkgs/servers/foundationdb/cmake.nix
index dc4df269eb5a..3d1ef3678759 100644
--- a/pkgs/servers/foundationdb/cmake.nix
+++ b/pkgs/servers/foundationdb/cmake.nix
@@ -64,14 +64,6 @@ let
 
         inherit patches;
 
-        # fix up the use of the very weird and custom 'fdb_install' command by just
-        # replacing it with cmake's ordinary version.
-        postPatch = ''
-          for x in bindings/c/CMakeLists.txt fdbserver/CMakeLists.txt fdbmonitor/CMakeLists.txt fdbbackup/CMakeLists.txt fdbcli/CMakeLists.txt; do
-            substituteInPlace $x --replace 'fdb_install' 'install'
-          done
-        '';
-
         # the install phase for cmake is pretty wonky right now since it's not designed to
         # coherently install packages as most linux distros expect -- it's designed to build
         # packaged artifacts that are shipped in RPMs, etc. we need to add some extra code to
