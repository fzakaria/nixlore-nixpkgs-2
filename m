From: "Anton Arapov" <arapov@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nodePackages.node-red: fix build
Date: Wed, 09 Sep 2020 15:47:27 +0000
Message-ID: <97554.patch.08d766de1c8e@nixpkgs.nixlore.dev>
In-Reply-To: <97554@nixpkgs.nixlore.dev>
References: <97554@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/97554/commits/08d766de1c8e27d69a9821006d7832d8224d49a2
X-GitHub-Login: arapov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

resolves issue #89205

Signed-off-by: Anton Arapov <arapov@gmail.com>
(cherry picked from commit e5701710e381d3b2de21bf968051bbeca7c831bb)
---
 pkgs/development/node-packages/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/node-packages/default.nix b/pkgs/development/node-packages/default.nix
index 61581e1a430a..faebe18e3103 100644
--- a/pkgs/development/node-packages/default.nix
+++ b/pkgs/development/node-packages/default.nix
@@ -103,7 +103,7 @@ let
     };
 
     node-red = super.node-red.override {
-      meta.broken = since "10";
+      buildInputs = [ self.node-pre-gyp ];
     };
 
     pnpm = super.pnpm.override {
