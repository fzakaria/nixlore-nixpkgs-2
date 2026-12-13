From: "Yiyu Zhou" <yiyu@yiyuzhou.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] gloox: enable strictDeps and structuredAttrs
Date: Sun, 13 Dec 2026 10:27:11 +0000
Message-ID: <601782.patch.b94dfa411760@nixpkgs.nixlore.dev>
In-Reply-To: <601782@nixpkgs.nixlore.dev>
References: <601782@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601782/commits/b94dfa4117600fd5bc032f2ec964dd878742c200
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gl/gloox/package.nix | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/pkgs/by-name/gl/gloox/package.nix b/pkgs/by-name/gl/gloox/package.nix
index 7ede1434140d..84e305e0ae87 100644
--- a/pkgs/by-name/gl/gloox/package.nix
+++ b/pkgs/by-name/gl/gloox/package.nix
@@ -43,12 +43,20 @@ stdenv.mkDerivation (finalAttrs: {
         $'#include <ctime>\n#include <stdio.h>'
   '';
 
+  strictDeps = true;
+  __structuredAttrs = true;
+
   buildInputs = lib.flatten [
     (lib.optional zlibSupport zlib)
     (lib.optional sslSupport openssl)
     (lib.optional idnSupport libidn)
   ];
 
+  # Config script runs on the build platform when other packages are built
+  postFixup = ''
+    patchShebangs --build $out/bin/gloox-config
+  '';
+
   meta = {
     description = "Portable high-level Jabber/XMPP library for C++";
     mainProgram = "gloox-config";
