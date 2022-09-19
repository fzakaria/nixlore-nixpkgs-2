From: =?utf-8?q?Nguy=E1=BB=85n_Gia_Phong?= <mcsinyx@disroot.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.moderngl: propagate build input glcontext
Date: Mon, 19 Sep 2022 18:01:46 +0000
Message-ID: <191950.patch.c838638c3eb8@nixpkgs.nixlore.dev>
In-Reply-To: <191950@nixpkgs.nixlore.dev>
References: <191950@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/191950/commits/c838638c3eb8042c90b80bd7785d7f64424808fd
X-GitHub-Login: McSinyx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

ModernGL tries to import glcontext at runtime.
---
 pkgs/development/python-modules/moderngl/default.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/moderngl/default.nix b/pkgs/development/python-modules/moderngl/default.nix
index 447d2b00b019..461a4a39e88a 100644
--- a/pkgs/development/python-modules/moderngl/default.nix
+++ b/pkgs/development/python-modules/moderngl/default.nix
@@ -18,7 +18,8 @@ buildPythonPackage rec {
 
   disabled = !isPy3k;
 
-  buildInputs = [ libGL libX11 glcontext ];
+  buildInputs = [ libGL libX11 ];
+  propagatedBuildInputs = [ glcontext ];
 
   # Tests need a display to run.
   doCheck = false;
