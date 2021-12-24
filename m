From: "Steven Sherry" <steven.sherry@affinityforapps.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] btop: Remove gcc11 as a nativeBuildInput for darwin since gcc11Stdenv is already set in all-packages.nix
Date: Fri, 24 Dec 2021 07:10:11 +0000
Message-ID: <151976.patch.0aaf5768e5f6@nixpkgs.nixlore.dev>
In-Reply-To: <151976@nixpkgs.nixlore.dev>
References: <151976@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/151976/commits/0aaf5768e5f664d6bbbe421bccf125e2316b246c
X-GitHub-Login: Steven0351
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/system/btop/default.nix | 7 ++-----
 1 file changed, 2 insertions(+), 5 deletions(-)

diff --git a/pkgs/tools/system/btop/default.nix b/pkgs/tools/system/btop/default.nix
index 2c1534976dac..70b1a78586cf 100644
--- a/pkgs/tools/system/btop/default.nix
+++ b/pkgs/tools/system/btop/default.nix
@@ -3,7 +3,6 @@
 , fetchFromGitHub
 , runCommand
 , darwin
-, gcc11
 }:
 
 stdenv.mkDerivation rec {
@@ -17,13 +16,11 @@ stdenv.mkDerivation rec {
     sha256 = "sha256-uKR1ogQwEoyxyWBiLnW8BsOsYgTpeIpKrKspq0JwYjY=";
   };
 
-  nativeBuildInputs = lib.optionals stdenv.isDarwin [ gcc11 ];
-
   hardeningDisable = lib.optionals (stdenv.isAarch64 && stdenv.isDarwin) [ "stackprotector" ];
 
-  ADDFLAGS = with darwin.apple_sdk;
+  ADDFLAGS = with darwin.apple_sdk.frameworks;
     lib.optional stdenv.isDarwin
-      "-F${frameworks.IOKit}/Library/Frameworks/";
+      "-F${IOKit}/Library/Frameworks/";
 
   buildInputs = with darwin.apple_sdk;
     lib.optionals stdenv.isDarwin [
