From: "Jonathan Ringer" <jonringer117@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 18/42] pixelnuke: make src name independent
Date: Mon, 03 Jan 2022 20:16:47 +0000
Message-ID: <153386.patch.b4792f641d9e@nixpkgs.nixlore.dev>
In-Reply-To: <153386@nixpkgs.nixlore.dev>
References: <153386@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/153386/commits/b4792f641d9e1ee32d21e0e2c5f31e81af44518d
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/graphics/pixelnuke/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/graphics/pixelnuke/default.nix b/pkgs/applications/graphics/pixelnuke/default.nix
index efc462383092..206bed47f186 100644
--- a/pkgs/applications/graphics/pixelnuke/default.nix
+++ b/pkgs/applications/graphics/pixelnuke/default.nix
@@ -11,7 +11,7 @@ stdenv.mkDerivation {
     sha256 = "03dp0p00chy00njl4w02ahxqiwqpjsrvwg8j4yi4dgckkc3gbh40";
   };
 
-  sourceRoot = "${src.name}/pixelnuke";
+  prePatch = "cd pixelnuke";
 
   buildInputs = [ libevent glew glfw ];
 
