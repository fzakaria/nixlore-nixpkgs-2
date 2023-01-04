From: "Dr Perceptron" <92106371+drperceptron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] ioquake3: install binaries into $out/bin
Date: Wed, 04 Jan 2023 10:03:41 +0000
Message-ID: <209008.patch.3c22923e0ae3@nixpkgs.nixlore.dev>
In-Reply-To: <209008@nixpkgs.nixlore.dev>
References: <209008@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/209008/commits/3c22923e0ae36754438c71be8db5f44402f773fb
X-GitHub-Login: drperceptron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/games/quake3/ioquake/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/games/quake3/ioquake/default.nix b/pkgs/games/quake3/ioquake/default.nix
index 2bbbb43c963c..8b718dafd42f 100644
--- a/pkgs/games/quake3/ioquake/default.nix
+++ b/pkgs/games/quake3/ioquake/default.nix
@@ -50,10 +50,10 @@ stdenv.mkDerivation {
 
   installTargets = [ "copyfiles" ];
 
-  installFlags = [ "COPYDIR=$(out)" ];
+  installFlags = [ "COPYDIR=$(out)" "COPYBINDIR=$(out)/bin" ];
 
   preInstall = ''
-    mkdir -p $out/baseq3
+    mkdir -p $out/baseq3 $out/bin
   '';
 
   meta = with lib; {
