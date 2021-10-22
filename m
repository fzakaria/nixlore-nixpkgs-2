From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] slides: 0.6.1 -> 0.6.2
Date: Fri, 22 Oct 2021 17:52:50 +0000
Message-ID: <142596.patch.6e38d72020a2@nixpkgs.nixlore.dev>
In-Reply-To: <142596@nixpkgs.nixlore.dev>
References: <142596@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/142596/commits/6e38d72020a218a3a2ef0a38be55c9a4e15255d1
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/misc/slides/default.nix | 14 ++++----------
 1 file changed, 4 insertions(+), 10 deletions(-)

diff --git a/pkgs/applications/misc/slides/default.nix b/pkgs/applications/misc/slides/default.nix
index 1484c104c2c4..23605f683a78 100644
--- a/pkgs/applications/misc/slides/default.nix
+++ b/pkgs/applications/misc/slides/default.nix
@@ -3,38 +3,32 @@
 , buildGoModule
 , fetchFromGitHub
 , go
-, python3
-, ruby
 }:
 
 buildGoModule rec {
   pname = "slides";
-  version = "0.6.1";
+  version = "0.6.2";
 
   src = fetchFromGitHub {
     owner = "maaslalani";
     repo = "slides";
     rev = "v${version}";
-    sha256 = "sha256-530OsO3Rg13nmFYOoouhWvy12Afd25O4We9RBHe1CmE=";
+    sha256 = "sha256-D2ex9/XN5JMKwn+g1cB77UMquYW9NdTzhCCvVtTOBfU=";
   };
 
   checkInputs = [
     bash
     go
-    python3
-    ruby
   ];
 
   vendorSha256 = "sha256-pI5/1LJVP/ZH64Dy2rUoOXM21oqJ8KA0/L8ClGRb5UY=";
 
   ldflags = [
-    "-s" "-w"
+    "-s"
+    "-w"
     "-X=main.Version=${version}"
   ];
 
-  # https://github.com/maaslalani/slides/issues/113
-  doCheck = false;
-
   meta = with lib; {
     description = "Terminal based presentation tool";
     homepage = "https://github.com/maaslalani/slides";
