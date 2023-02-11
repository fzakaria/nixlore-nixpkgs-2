From: "Raito Bezarius" <masterancpp@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 23/24] those who play further
Date: Sat, 11 Feb 2023 19:26:06 +0000
Message-ID: <215865.patch.079f8841d4e8@nixpkgs.nixlore.dev>
In-Reply-To: <215865@nixpkgs.nixlore.dev>
References: <215865@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/215865/commits/079f8841d4e83d82bd197aef7a01fc569b27ec67
X-GitHub-Login: JulienMalka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/baserow/default.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/servers/baserow/default.nix b/pkgs/servers/baserow/default.nix
index b0a118144bb1..4270eadadea3 100644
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
         version = "1.16.0";
         foramt = "setuptools";
 
+        patches = extraPremiumPatches;
+
         src = fetchFromGitHub {
           owner = "bram2w";
           repo = pname;
