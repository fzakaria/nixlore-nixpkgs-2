From: "Jerry" <42114389+JerrySM64@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] Updated Shotcut to 23.07.29
Date: Wed, 16 Aug 2023 13:15:32 +0000
Message-ID: <249538.patch.b1a755b58c59@nixpkgs.nixlore.dev>
In-Reply-To: <249538@nixpkgs.nixlore.dev>
References: <249538@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/249538/commits/b1a755b58c5928187407e49b98e0519c1a01b835
X-GitHub-Login: JerrySM64
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Bumped Shotcut up to version 23.07.29. Might need to correct the sha256 hash though
---
 pkgs/applications/video/shotcut/default.nix | 7 +++++--
 1 file changed, 5 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/video/shotcut/default.nix b/pkgs/applications/video/shotcut/default.nix
index 5abc6c47a134..769af1f5a0a4 100644
--- a/pkgs/applications/video/shotcut/default.nix
+++ b/pkgs/applications/video/shotcut/default.nix
@@ -23,13 +23,16 @@ assert lib.versionAtLeast mlt.version "6.24.0";
 
 mkDerivation rec {
   pname = "shotcut";
-  version = "21.09.20";
+  version = "23.07.29";
 
   src = fetchFromGitHub {
     owner = "mltframework";
     repo = "shotcut";
     rev = "v${version}";
-    sha256 = "1y46n5gmlayfl46l0vhg5g5dbbc0sg909mxb68sia0clkaas8xrh";
+    ### Version 21.09.20
+    # sha256 = "1y46n5gmlayfl46l0vhg5g5dbbc0sg909mxb68sia0clkaas8xrh";
+    ### Version 23.07.29 after 'nix-hash shotcut-linux-x86_64-230729.txz --flat --base32 --type sha256'
+    sha256 = "01ary9y8bkf2wwmj4cgjrisp85inrmqbm37g46raq4kalzhxglk4";
   };
 
   nativeBuildInputs = [ pkg-config qmake ];
