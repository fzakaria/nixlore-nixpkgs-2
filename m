From: "Sergei Trofimovich" <slyich@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] dsd: 2018-07-01 -> 2022-03-14
Date: Fri, 20 May 2022 07:53:48 +0000
Message-ID: <173724.patch.3fec0ba2c654@nixpkgs.nixlore.dev>
In-Reply-To: <173724@nixpkgs.nixlore.dev>
References: <173724@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/173724/commits/3fec0ba2c6548d9b86a0e1f2e9f021e7ed3ff5d2
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Among other thigs fixes build failure against upstream gcc-10:

    ld: CMakeFiles/dsd.dir/src/x2tdma_voice.c.o:(.bss+0x0): multiple definition of `exitflag'; CMakeFiles/dsd.dir/src/dmr_data.c.o:(.bss+0x0): first defined here
---
 pkgs/applications/radio/dsd/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/applications/radio/dsd/default.nix b/pkgs/applications/radio/dsd/default.nix
index 46b851ec704e..e885270370ec 100644
--- a/pkgs/applications/radio/dsd/default.nix
+++ b/pkgs/applications/radio/dsd/default.nix
@@ -7,13 +7,13 @@ assert portaudioSupport -> portaudio != null;
 
 stdenv.mkDerivation rec {
   pname = "dsd";
-  version = "2018-07-01";
+  version = "2022-03-14";
 
   src = fetchFromGitHub {
     owner = "szechyjs";
     repo = "dsd";
-    rev = "f175834e45a1a190171dff4597165b27d6b0157b";
-    sha256 = "0w4r13sxvjwacdwxr326zr6p77a8p6ny0g6im574jliw5j3shlhr";
+    rev = "59423fa46be8b41ef0bd2f3d2b45590600be29f0";
+    sha256 = "128gvgkanvh4n5bjnzkfk419hf5fdbad94fb8d8lv67h94vfchyd";
   };
 
   nativeBuildInputs = [ cmake ];
