From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] zinc: 0.3.5 -> 0.3.6
Date: Thu, 19 Jan 2023 06:43:06 +0000
Message-ID: <211531.patch.f0cfa76f76f0@nixpkgs.nixlore.dev>
In-Reply-To: <211531@nixpkgs.nixlore.dev>
References: <211531@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/211531/commits/f0cfa76f76f09b9ab6bf1a7cbf7cfd7d74f49f4b
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/search/zinc/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/servers/search/zinc/default.nix b/pkgs/servers/search/zinc/default.nix
index 464960fad5dd..3c844ee5eb8f 100644
--- a/pkgs/servers/search/zinc/default.nix
+++ b/pkgs/servers/search/zinc/default.nix
@@ -4,12 +4,12 @@
 , buildNpmPackage
 }:
 let
-  version = "0.3.5";
+  version = "0.3.6";
   src = fetchFromGitHub {
     owner = "zinclabs";
     repo = "zinc";
     rev = "v${version}";
-    sha256 = "sha256-qu3foI5Rnt2sf+B+roJOwUNvOfawKmcKq7UrmviQsHA=";
+    sha256 = "sha256-7pPVX/jdHN7EMss6/uRZqJO+zDfDLZv/iG5iboB+s64=";
   };
 
   webui = buildNpmPackage {
@@ -36,7 +36,7 @@ buildGoModule rec {
     cp -r ${webui}/share/zinc-ui web/dist
   '';
 
-  vendorSha256 = "sha256-akjb0cxHbITKS26c+7lVSHWO/KRoQVVKzAOra+tdAD8=";
+  vendorHash = "sha256-akjb0cxHbITKS26c+7lVSHWO/KRoQVVKzAOra+tdAD8=";
   subPackages = [ "cmd/zinc" ];
 
   CGO_ENABLED = 0;
