From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] xjump-sdl: init at 3.0.4
Date: Thu, 23 Mar 2023 19:04:23 +0000
Message-ID: <222775.patch.069d4b421d16@nixpkgs.nixlore.dev>
In-Reply-To: <222775@nixpkgs.nixlore.dev>
References: <222775@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/222775/commits/069d4b421d165e86919da8f120e853cc0fa371ba
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/games/xjump-sdl/default.nix | 22 ++++++++++++++++++++++
 1 file changed, 22 insertions(+)
 create mode 100644 pkgs/games/xjump-sdl/default.nix

diff --git a/pkgs/games/xjump-sdl/default.nix b/pkgs/games/xjump-sdl/default.nix
new file mode 100644
index 000000000000..22cd8c790638
--- /dev/null
+++ b/pkgs/games/xjump-sdl/default.nix
@@ -0,0 +1,22 @@
+{ pkgs ? import <nixpkgs> {} }:
+
+let
+  xjump = pkgs.stdenv.mkDerivation {
+    name = "xjump-sdl";
+    version = "3.0.4";
+    src = pkgs.fetchFromGitHub {
+      owner = "hugomg";
+      repo = "xjump-sdl";
+      rev = "ca9af83a62806556ce63bd833bf2f67c81eef4b8";
+      sha256 = "PiUFfV/fKe79ZYitYbUChEkBO6bsW5XXHIl9gBWhTNU=";
+    };
+    buildInputs = [ pkgs.SDL2 ];
+    preConfigure = "./configure";
+    installPhase = "make && make install";
+    meta = with pkgs.lib; {
+      description = "The falling tower game";
+      license = licenses.gpl3;
+      maintainers = with maintainers; [ ];
+    };
+  };
+in xjump
