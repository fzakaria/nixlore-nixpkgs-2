From: "Luflosi" <luflosi@luflosi.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] kitty: disable hardening feature based on more accurate condition
Date: Sun, 04 Oct 2020 17:11:14 +0000
Message-ID: <99577.patch.11deddb7c801@nixpkgs.nixlore.dev>
In-Reply-To: <99577@nixpkgs.nixlore.dev>
References: <99577@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/99577/commits/11deddb7c801bbfa89e1e2695194454a36740fb2
X-GitHub-Login: Luflosi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The `strictoverflow` hardening feature causes a build failure when using Clang as the compiler, not just on Darwin.
---
 pkgs/applications/misc/kitty/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/misc/kitty/default.nix b/pkgs/applications/misc/kitty/default.nix
index 65d7df72489f..362a5285685e 100644
--- a/pkgs/applications/misc/kitty/default.nix
+++ b/pkgs/applications/misc/kitty/default.nix
@@ -68,7 +68,7 @@ buildPythonApplication rec {
   ];
 
   # Causes build failure due to warning
-  hardeningDisable = stdenv.lib.optional stdenv.isDarwin "strictoverflow";
+  hardeningDisable = stdenv.lib.optional stdenv.cc.isClang "strictoverflow";
 
   dontConfigure = true;
 
