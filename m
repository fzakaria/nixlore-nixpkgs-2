From: "Anton Arapov" <arapov@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nodePackages.node-red: fix build
Date: Wed, 09 Sep 2020 05:58:41 +0000
Message-ID: <97506.patch.43a6e63b317f@nixpkgs.nixlore.dev>
In-Reply-To: <97506@nixpkgs.nixlore.dev>
References: <97506@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/97506/commits/43a6e63b317fbaf425c53aff9f8a4c7c0f40ad9b
X-GitHub-Login: arapov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

resolves issue #89205

Signed-off-by: Anton Arapov <arapov@gmail.com>
(cherry picked from commit e5701710e381d3b2de21bf968051bbeca7c831bb)
---
 pkgs/development/node-packages/default-v10.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/development/node-packages/default-v10.nix b/pkgs/development/node-packages/default-v10.nix
index 65b537ad50f7..ead99ec4f4f0 100644
--- a/pkgs/development/node-packages/default-v10.nix
+++ b/pkgs/development/node-packages/default-v10.nix
@@ -66,6 +66,10 @@ nodePackages // {
     buildInputs = [ nodePackages.node-pre-gyp ];
   };
 
+  node-red = nodePackages.node-red.override {
+    buildInputs = [ nodePackages.node-pre-gyp ];
+  };
+
   node2nix =  nodePackages.node2nix.override {
     buildInputs = [ pkgs.makeWrapper ];
     postInstall = ''
