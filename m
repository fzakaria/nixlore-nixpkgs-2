From: "Raito Bezarius" <masterancpp@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 19/24] those who play further
Date: Fri, 09 Jun 2023 16:32:58 +0000
Message-ID: <236877.patch.900f4ee1db1a@nixpkgs.nixlore.dev>
In-Reply-To: <236877@nixpkgs.nixlore.dev>
References: <236877@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/236877/commits/900f4ee1db1a09ed5743291654b34fae245e5ad4
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/baserow/default.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/servers/baserow/default.nix b/pkgs/servers/baserow/default.nix
index 3e1e183562ed..72ad95db33c0 100644
--- a/pkgs/servers/baserow/default.nix
+++ b/pkgs/servers/baserow/default.nix
@@ -5,6 +5,7 @@
 , callPackage
 , antlr4_9
 , nixosTests
+, extraPremiumPatches ? []
 }:
 
 let
@@ -19,6 +20,8 @@ let
         version = "1.17.2";
         foramt = "setuptools";
 
+        patches = extraPremiumPatches;
+
         src = fetchFromGitHub {
           owner = "bram2w";
           repo = pname;
