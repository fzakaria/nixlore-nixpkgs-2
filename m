From: "Kier Davis" <me@kierdavis.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] freesweep: 1.0.1 -> 1.0.2
Date: Wed, 29 Jun 2022 13:43:41 +0000
Message-ID: <179571.patch.cddb7a9d3b7b@nixpkgs.nixlore.dev>
In-Reply-To: <179571@nixpkgs.nixlore.dev>
References: <179571@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/179571/commits/cddb7a9d3b7b5de1f101ab859ed86a06c8ffc5c4
X-GitHub-Login: kierdavis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/games/freesweep/default.nix | 23 ++---------------------
 1 file changed, 2 insertions(+), 21 deletions(-)

diff --git a/pkgs/games/freesweep/default.nix b/pkgs/games/freesweep/default.nix
index b0d556914fa7..b94b1fda062b 100644
--- a/pkgs/games/freesweep/default.nix
+++ b/pkgs/games/freesweep/default.nix
@@ -3,34 +3,15 @@
 
 stdenv.mkDerivation rec {
   pname = "freesweep";
-  version = "1.0.1";
+  version = "1.0.2";
 
   src = fetchFromGitHub {
     owner = "rwestlund";
     repo = "freesweep";
     rev = "v${version}";
-    sha256 = "0grkwmz9whg1vlnk6gbr0vv9i2zgbd036182pk0xj4cavaj9rpjb";
+    hash = "sha256-iuu81yHbNrjdPsimBrPK58PJ0d8i3ySM7rFUG/d8NJM";
   };
 
-  patches = [
-    # Pull fix pending upstream inclusion for -fno-common toolchains
-    # like upstream gcc-10+ or clang-13:
-    #  https://github.com/rwestlund/freesweep/pull/8
-    (fetchpatch {
-      name = "fno-common.patch";
-      url = "https://github.com/rwestlund/freesweep/commit/a86245df4f3ff276a393f799d737d28a5cb0a5a8.patch";
-      sha256 = "13gs3bjb68ixyn9micza7gjd489rd2f5pdrv6sip9fsa6ya29xky";
-    })
-
-    # Pull fix pending upstream inclusion for ncurses-6.3:
-    #  https://github.com/rwestlund/freesweep/pull/10
-    (fetchpatch {
-      name = "ncurses-6.3.patch";
-      url = "https://github.com/rwestlund/freesweep/commit/b0aef2bd0b2409d1e859af7d29bf2d86fc7bcea7.patch";
-      sha256 = "1nzvmvxhjxgm8228h1zz16w62iy6lak5sibif1s1f6p1ssn659jp";
-    })
-  ];
-
   nativeBuildInputs = [ updateAutotoolsGnuConfigScriptsHook ];
   buildInputs = [ ncurses ];
 
