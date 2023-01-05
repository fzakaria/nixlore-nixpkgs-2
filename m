From: "K900" <me@0upti.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] starship: add git to checkInputs
Date: Thu, 05 Jan 2023 00:28:27 +0000
Message-ID: <209118.patch.89ec49e8c5aa@nixpkgs.nixlore.dev>
In-Reply-To: <209118@nixpkgs.nixlore.dev>
References: <209118@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/209118/commits/89ec49e8c5aa6d45c15841b55b1df4fa1a9d5d43
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixes build after 3eec3c8fed0251563841e26e044600139c2f92eb
---
 pkgs/tools/misc/starship/default.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/tools/misc/starship/default.nix b/pkgs/tools/misc/starship/default.nix
index 999079e55860..3688957af704 100644
--- a/pkgs/tools/misc/starship/default.nix
+++ b/pkgs/tools/misc/starship/default.nix
@@ -5,6 +5,7 @@
 , installShellFiles
 , cmake
 , fetchpatch
+, git
 , nixosTests
 , Security
 , Foundation
@@ -37,6 +38,8 @@ rustPlatform.buildRustPackage rec {
 
   cargoHash = "sha256-hs0ImaozKH6QcUfts+oseUqecg7bGX5cx50ixnNamW8=";
 
+  checkInputs = [ git ];
+
   preCheck = ''
     HOME=$TMPDIR
   '';
