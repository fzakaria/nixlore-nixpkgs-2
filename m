From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] zgrab2: update version identifier
Date: Mon, 29 May 2023 14:18:59 +0000
Message-ID: <234805.patch.7e067fcf0c62@nixpkgs.nixlore.dev>
In-Reply-To: <234805@nixpkgs.nixlore.dev>
References: <234805@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/234805/commits/7e067fcf0c623a0cfbf7b6d3e0ce3f92982b285f
X-GitHub-Login: juliusrickert
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/security/zgrab2/default.nix | 9 +++++----
 1 file changed, 5 insertions(+), 4 deletions(-)

diff --git a/pkgs/tools/security/zgrab2/default.nix b/pkgs/tools/security/zgrab2/default.nix
index 03b58949d8ad..c91c1b876099 100644
--- a/pkgs/tools/security/zgrab2/default.nix
+++ b/pkgs/tools/security/zgrab2/default.nix
@@ -5,13 +5,12 @@
 
 buildGoModule rec {
   pname = "zgrab2";
-  version = "20230323-${lib.strings.substring 0 7 rev}";
-  rev = "911c86f13080ceae98f8d63d1ae0e85c4a8f7f61";
+  version = "unstable-2023-03-23";
 
   src = fetchFromGitHub {
     owner = "zmap";
     repo = pname;
-    inherit rev;
+    rev = "911c86f13080ceae98f8d63d1ae0e85c4a8f7f61";
     hash = "sha256-VOWkBM/SziY3jiIaYYWq+LRzG4vKitiscqdIDfRUkYY=";
   };
 
@@ -24,7 +23,9 @@ buildGoModule rec {
     ./fix-go-version-error.patch
   ];
 
-  subPackages = [ "cmd/zgrab2" ];
+  subPackages = [
+    "cmd/zgrab2"
+  ];
 
   meta = with lib; {
     description = "Web application scanner";
