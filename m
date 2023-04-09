From: "K900" <me@0upti.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] pypy_prebuilt: fix libgcc_s reference
Date: Sun, 09 Apr 2023 13:46:07 +0000
Message-ID: <225423.patch.1c65dae56935@nixpkgs.nixlore.dev>
In-Reply-To: <225423@nixpkgs.nixlore.dev>
References: <225423@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/225423/commits/1c65dae569350506aa64cc6f0be9a3992f50c248
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/interpreters/python/pypy/prebuilt.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/interpreters/python/pypy/prebuilt.nix b/pkgs/development/interpreters/python/pypy/prebuilt.nix
index 4b47c642eca4..bed5cc6c5bbb 100644
--- a/pkgs/development/interpreters/python/pypy/prebuilt.nix
+++ b/pkgs/development/interpreters/python/pypy/prebuilt.nix
@@ -70,7 +70,7 @@ in with passthru; stdenv.mkDerivation {
     ncurses6
     sqlite
     zlib
-    stdenv.cc.cc.libgcc or null
+    stdenv.cc.cc.lib
   ] ++ lib.optionals stdenv.isLinux [
     tcl-8_5
     tk-8_5
