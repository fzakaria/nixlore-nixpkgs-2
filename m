From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: antlr-runtime-cpp build issue affecting nixos rebuild
Date: Thu, 27 Oct 2022 01:19:08 +0000
Message-ID: <197985.c1292843789@nixpkgs.nixlore.dev>
In-Reply-To: <197985@nixpkgs.nixlore.dev>
References: <197985@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/197985#issuecomment-1292843789
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Can be fixed with:
```
diff --git a/pkgs/development/tools/parsing/antlr/4.nix b/pkgs/development/tools/parsing/antlr/4.nix
index 85938153862..8753bb834de 100644
--- a/pkgs/development/tools/parsing/antlr/4.nix
+++ b/pkgs/development/tools/parsing/antlr/4.nix
@@ -77,7 +77,7 @@ let
         pname = "antlr-runtime-cpp";
         inherit version;
         src = source;
-        sourceRoot = "runtime/Cpp";
+        sourceRoot = "source/runtime/Cpp";

         outputs = [ "out" "dev" "doc" ];
```
