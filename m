From: "Dr Perceptron" <92106371+drperceptron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] flex: backwards-compatible executable alias `lex`
Date: Sun, 16 Jan 2022 12:24:16 +0000
Message-ID: <155208.patch.946f5dd980bd@nixpkgs.nixlore.dev>
In-Reply-To: <155208@nixpkgs.nixlore.dev>
References: <155208@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/155208/commits/946f5dd980bde493da19312a290c7d9ef3ac32bb
X-GitHub-Login: drperceptron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tools/parsing/flex/default.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/development/tools/parsing/flex/default.nix b/pkgs/development/tools/parsing/flex/default.nix
index 58f0bb54fb1a..8991c1419f2a 100644
--- a/pkgs/development/tools/parsing/flex/default.nix
+++ b/pkgs/development/tools/parsing/flex/default.nix
@@ -47,6 +47,10 @@ stdenv.mkDerivation rec {
 
   dontDisableStatic = stdenv.buildPlatform != stdenv.hostPlatform;
 
+  postInstall = ''
+    ln -s $out/bin/flex $out/bin/lex
+  '';
+
   meta = with lib; {
     homepage = "https://github.com/westes/flex";
     description = "A fast lexical analyser generator";
