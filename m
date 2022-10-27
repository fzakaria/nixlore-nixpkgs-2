From: "Luna Nova" <git@lunnova.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] antlr4_x.runtime.cpp: fix build error due to sourceRoot missing source prefix
Date: Thu, 27 Oct 2022 03:01:06 +0000
Message-ID: <198002.patch.d7139b5cf771@nixpkgs.nixlore.dev>
In-Reply-To: <198002@nixpkgs.nixlore.dev>
References: <198002@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/198002/commits/d7139b5cf771f55d16950c2692793e3103bb2e2d
X-GitHub-Login: LunNova
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixes https://github.com/NixOS/nixpkgs/issues/197985

Patch from @NickCao https://github.com/NixOS/nixpkgs/issues/197985#issuecomment-1292843789
---
 pkgs/development/tools/parsing/antlr/4.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/tools/parsing/antlr/4.nix b/pkgs/development/tools/parsing/antlr/4.nix
index 85938153862c..8753bb834de5 100644
--- a/pkgs/development/tools/parsing/antlr/4.nix
+++ b/pkgs/development/tools/parsing/antlr/4.nix
@@ -77,7 +77,7 @@ let
         pname = "antlr-runtime-cpp";
         inherit version;
         src = source;
-        sourceRoot = "runtime/Cpp";
+        sourceRoot = "source/runtime/Cpp";
 
         outputs = [ "out" "dev" "doc" ];
 
