From: "Chao Guo" <jeffguorg@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] Allow override allowGoReference for gophernotes
Date: Mon, 24 Oct 2022 15:25:13 +0000
Message-ID: <197582.patch.6ca913e91ac1@nixpkgs.nixlore.dev>
In-Reply-To: <197582@nixpkgs.nixlore.dev>
References: <197582@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/197582/commits/6ca913e91ac14430787a2dc87390797f77894dab
X-GitHub-Login: jeffguorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/editors/gophernotes/default.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/applications/editors/gophernotes/default.nix b/pkgs/applications/editors/gophernotes/default.nix
index 9efb2fd57714..b426185da966 100644
--- a/pkgs/applications/editors/gophernotes/default.nix
+++ b/pkgs/applications/editors/gophernotes/default.nix
@@ -1,6 +1,7 @@
 { lib
 , buildGoModule
 , fetchFromGitHub
+, allowGoReference ? false
 }:
 
 buildGoModule rec {
@@ -15,6 +16,10 @@ buildGoModule rec {
   };
 
   vendorSha256 = "sha256-iIBqx52fD12R+7MSjQNihMYYtZ9vPAdJndOG4YJVhy4=";
+  
+  # Allow gophernotes to reach go paths when pulling down third party modules
+  # or it might fail, complaining that it cannot find GOROOT
+  allowGoReference = allowGoReference;
 
   meta = with lib; {
     description = "Go kernel for Jupyter notebooks";
