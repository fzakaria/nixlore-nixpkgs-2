From: =?utf-8?q?St=C3=A9phan_Kochen?= <git@stephank.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 087/100] lua: add back Darwin makeBinaryWrapper fix
Date: Sun, 11 Sep 2022 18:24:18 +0000
Message-ID: <190824.patch.2623fc4a78b7@nixpkgs.nixlore.dev>
In-Reply-To: <190824@nixpkgs.nixlore.dev>
References: <190824@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/190824/commits/2623fc4a78b76cbf4253cb765c80c6d3be8cc03a
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/interpreters/lua-5/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/interpreters/lua-5/default.nix b/pkgs/development/interpreters/lua-5/default.nix
index 39de72785437..7a43b92b2051 100644
--- a/pkgs/development/interpreters/lua-5/default.nix
+++ b/pkgs/development/interpreters/lua-5/default.nix
@@ -61,6 +61,7 @@ let
     in rec {
         buildEnv = callPackage ./wrapper.nix {
           lua = self;
+          makeWrapper = makeBinaryWrapper;
           inherit (luaPackages) requiredLuaModules;
         };
         withPackages = import ./with-packages.nix { inherit buildEnv luaPackages;};
