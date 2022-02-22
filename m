From: "Matt Sawyer" <matt.sawyer@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] eternal-terminal: remove broken linker flag for c++fs
Date: Tue, 22 Feb 2022 19:37:06 +0000
Message-ID: <161416.patch.2c3c3072502a@nixpkgs.nixlore.dev>
In-Reply-To: <161416@nixpkgs.nixlore.dev>
References: <161416@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/161416/commits/2c3c3072502a081e49202a8b3a02ed84a47c48d8
X-GitHub-Login: mattsawyer77
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/networking/eternal-terminal/default.nix | 4 ----
 1 file changed, 4 deletions(-)

diff --git a/pkgs/tools/networking/eternal-terminal/default.nix b/pkgs/tools/networking/eternal-terminal/default.nix
index 63560ce7ad6a..035a99103fc7 100644
--- a/pkgs/tools/networking/eternal-terminal/default.nix
+++ b/pkgs/tools/networking/eternal-terminal/default.nix
@@ -42,10 +42,6 @@ stdenv.mkDerivation rec {
     "-std=c++17"
   ];
 
-  LDFLAGS = lib.optional stdenv.cc.isClang [
-    "-lc++fs"
-  ];
-
   meta = with lib; {
     description = "Remote shell that automatically reconnects without interrupting the session";
     homepage = "https://eternalterminal.dev/";
