From: =?utf-8?q?J=C3=B6rg_Thalheim?= <joerg@thalheim.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] nodePackages.pulp: fix build
Date: Sat, 30 May 2020 11:31:42 +0000
Message-ID: <89210.patch.fee8e7991a2f@nixpkgs.nixlore.dev>
In-Reply-To: <89210@nixpkgs.nixlore.dev>
References: <89210@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/89210/commits/fee8e7991a2fcd94a57360fb658d9d3f7509fdfc
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/node-packages/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/node-packages/default.nix b/pkgs/development/node-packages/default.nix
index ac442e2e07f2..271df4449bc3 100644
--- a/pkgs/development/node-packages/default.nix
+++ b/pkgs/development/node-packages/default.nix
@@ -117,7 +117,7 @@ nodePackages // {
   };
 
   pulp = nodePackages.pulp.override {
-    meta.broken = since "10";
+    npmFlags = "--ignore-scripts";
   };
 
   ssb-server = nodePackages.ssb-server.override {
