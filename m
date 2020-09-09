From: "Jonas Carpay" <jonascarpay@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gambatte: add alsa dependency, 2016-05-03 -> 2020-03-14
Date: Wed, 09 Sep 2020 06:26:51 +0000
Message-ID: <97507.patch.9db2ca30ac81@nixpkgs.nixlore.dev>
In-Reply-To: <97507@nixpkgs.nixlore.dev>
References: <97507@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/97507/commits/9db2ca30ac8141c776ac2c6e170c848698de22e8
X-GitHub-Login: jonascarpay
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/games/gambatte/default.nix | 10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

diff --git a/pkgs/games/gambatte/default.nix b/pkgs/games/gambatte/default.nix
index ac099e21d56f..b2a2f0a3f92d 100644
--- a/pkgs/games/gambatte/default.nix
+++ b/pkgs/games/gambatte/default.nix
@@ -1,17 +1,17 @@
-{ stdenv, fetchFromGitHub, scons, qt4 }:
+{ stdenv, fetchFromGitHub, scons, qt4, alsaLib }:
 
 stdenv.mkDerivation {
   pname = "gambatte";
-  version = "2016-05-03";
+  version = "2020-03-14";
 
   src = fetchFromGitHub {
     owner = "sinamas";
     repo = "gambatte";
-    rev = "f8a810b103c4549f66035dd2be4279c8f0d95e77";
-    sha256 = "1arv4zkh3fhrghsykl4blazc9diw09m44pyff1059z5b98smxy3v";
+    rev = "56e3371151b5ee86dcdcf4868324ebc6de220bc9";
+    sha256 = "0cc6zcvxpvi5hgcssb1zy0fkj9nk7n0d2xm88a4v05kpm5zw7sh2";
   };
 
-  buildInputs = [ scons qt4 ];
+  buildInputs = [ scons qt4 alsaLib ];
 
   patches = [ ./fix-scons-paths.patch ];
 
