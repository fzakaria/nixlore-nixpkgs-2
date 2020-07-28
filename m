From: "Xaver Hellauer" <xaver.hellauer@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] xsel and clipnotify binaries in nativeBuildInputs
Date: Tue, 28 Jul 2020 15:06:30 +0000
Message-ID: <94085.patch.cbb9af628ebf@nixpkgs.nixlore.dev>
In-Reply-To: <94085@nixpkgs.nixlore.dev>
References: <94085@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/94085/commits/cbb9af628ebf330f9e730e4aae74a007ff4316af
X-GitHub-Login: xaverh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/misc/clipmenu/default.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/applications/misc/clipmenu/default.nix b/pkgs/applications/misc/clipmenu/default.nix
index 409865692c68..6759521bef12 100644
--- a/pkgs/applications/misc/clipmenu/default.nix
+++ b/pkgs/applications/misc/clipmenu/default.nix
@@ -17,7 +17,8 @@ stdenv.mkDerivation rec {
     substituteInPlace ./Makefile --replace /usr "$out"
   '';
 
-  buildInputs = [ makeWrapper xsel clipnotify ];
+  buildInputs = [ makeWrapper ];
+  nativeBuildInputs = [ xsel clipnotify ];
 
   installPhase = ''
     for bin in $out/bin/*; do
