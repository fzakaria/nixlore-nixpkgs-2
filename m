From: "Mathieu Fenniak" <mathieu@fenniak.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] steampipe: 0.13.4 -> 0.15.0
Date: Fri, 08 Jul 2022 21:36:09 +0000
Message-ID: <180775.patch.2f784861e1c4@nixpkgs.nixlore.dev>
In-Reply-To: <180775@nixpkgs.nixlore.dev>
References: <180775@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/180775/commits/2f784861e1c4311836f4699326d31b97a06074f4
X-GitHub-Login: mfenniak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changed to buildGo118Module as steampipe 0.14+ requires Go 1.18
---
 pkgs/tools/misc/steampipe/default.nix | 10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

diff --git a/pkgs/tools/misc/steampipe/default.nix b/pkgs/tools/misc/steampipe/default.nix
index cf6051d7bdde..6ff87a680313 100644
--- a/pkgs/tools/misc/steampipe/default.nix
+++ b/pkgs/tools/misc/steampipe/default.nix
@@ -1,17 +1,17 @@
-{ stdenv, lib, buildGoModule, fetchFromGitHub, installShellFiles }:
+{ stdenv, lib, buildGo118Module, fetchFromGitHub, installShellFiles }:
 
-buildGoModule rec {
+buildGo118Module rec {
   pname = "steampipe";
-  version = "0.13.4";
+  version = "0.15.0";
 
   src = fetchFromGitHub {
     owner = "turbot";
     repo = "steampipe";
     rev = "v${version}";
-    sha256 = "sha256-Qq8i/uU2TtrEpvTPFmnZdku2vNo5O240dAT2OQKel1U=";
+    sha256 = "sha256-ly64p8shbhixLbK9hpDNYhmBKoAt4iXB//pdFSIYZMc=";
   };
 
-  vendorSha256 = "sha256-pEQG9BHhsVDVSOoKJBocLXMLjmP72RM+GXz4nYD4D7s=";
+  vendorSha256 = "sha256-/VU8VNDqU7CMm/lIBqTChyUWP4svVCgsw0CBcp/u+U0=";
   proxyVendor = true;
 
   nativeBuildInputs = [ installShellFiles ];
