From: "Yiyu Zhou" <yiyu@yiyuzhou.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] abbaye-des-morts: enable strictDeps and structuredAttrs
Date: Sun, 13 Dec 2026 10:33:15 +0000
Message-ID: <601785.patch.925ec2e4ff11@nixpkgs.nixlore.dev>
In-Reply-To: <601785@nixpkgs.nixlore.dev>
References: <601785@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601785/commits/925ec2e4ff11683861d42396843c0c1628617cd6
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ab/abbaye-des-morts/package.nix | 10 +++++++++-
 1 file changed, 9 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/ab/abbaye-des-morts/package.nix b/pkgs/by-name/ab/abbaye-des-morts/package.nix
index 6cff999a347b..fa842130fd5e 100644
--- a/pkgs/by-name/ab/abbaye-des-morts/package.nix
+++ b/pkgs/by-name/ab/abbaye-des-morts/package.nix
@@ -18,6 +18,9 @@ stdenv.mkDerivation (finalAttrs: {
     sha256 = "sha256-muJt1cml0nYdgl0v8cudpUXcdSntc49e6zICTCwzkks=";
   };
 
+  strictDeps = true;
+  __structuredAttrs = true;
+
   buildInputs = [
     SDL2
     SDL2_image
@@ -30,9 +33,14 @@ stdenv.mkDerivation (finalAttrs: {
   ]
   ++ lib.optional stdenv.hostPlatform.isDarwin "PLATFORM=mac";
 
+  postPatch = ''
+    # Host sdl2-config, which is not on PATH with strictDeps
+    substituteInPlace Makefile \
+      --replace-fail "sdl2-config" "${lib.getExe' (lib.getDev SDL2) "sdl2-config"}"
+  ''
   # Even with PLATFORM=mac, the Makefile specifies some GCC-specific CFLAGS that
   # are not supported by modern Clang on macOS
-  postPatch = lib.optionalString stdenv.hostPlatform.isDarwin ''
+  + lib.optionalString stdenv.hostPlatform.isDarwin ''
     substituteInPlace Makefile \
       --replace-fail "-funswitch-loops" "" \
       --replace-fail "-fgcse-after-reload" ""
