From: "Robert Hensing" <robert@roberthensing.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] esbuild_netlify: Add netlify-cli to tests
Date: Mon, 07 Nov 2022 02:59:28 +0000
Message-ID: <199961.patch.b234d4f06d75@nixpkgs.nixlore.dev>
In-Reply-To: <199961@nixpkgs.nixlore.dev>
References: <199961@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/199961/commits/b234d4f06d75dc2ac2caafb6e3be83d940715a96
X-GitHub-Login: viraptor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tools/esbuild/netlify.nix | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/pkgs/development/tools/esbuild/netlify.nix b/pkgs/development/tools/esbuild/netlify.nix
index 939458892f04..6520c53dd1f4 100644
--- a/pkgs/development/tools/esbuild/netlify.nix
+++ b/pkgs/development/tools/esbuild/netlify.nix
@@ -2,6 +2,7 @@
 , buildGoModule
 , fetchFromGitHub
 , fetchpatch
+, netlify-cli
 }:
 
 buildGoModule rec {
@@ -29,6 +30,12 @@ buildGoModule rec {
     })
   ];
 
+  passthru = {
+    tests = {
+      inherit netlify-cli;
+    };
+  };
+
   meta = with lib; {
     description = "A fork of esbuild maintained by netlify";
     homepage = "https://github.com/netlify/esbuild";
