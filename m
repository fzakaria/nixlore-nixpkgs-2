From: "Ilan Joselevich" <personal@ilanjoselevich.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] discocss: make discord target binary configurable
Date: Tue, 25 Oct 2022 20:28:16 +0000
Message-ID: <197788.patch.e5338d66c5dd@nixpkgs.nixlore.dev>
In-Reply-To: <197788@nixpkgs.nixlore.dev>
References: <197788@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/197788/commits/e5338d66c5dd130bd90fcdcb0cd5cc2597a8d185
X-GitHub-Login: Kranzes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/misc/discocss/default.nix | 10 ++++++++++
 1 file changed, 10 insertions(+)

diff --git a/pkgs/tools/misc/discocss/default.nix b/pkgs/tools/misc/discocss/default.nix
index c44d37505155..9d9c786a4e7c 100644
--- a/pkgs/tools/misc/discocss/default.nix
+++ b/pkgs/tools/misc/discocss/default.nix
@@ -4,6 +4,7 @@
 , discordAlias ? false
 , discord
 , makeWrapper
+, fetchpatch
 }:
 
 stdenvNoCC.mkDerivation rec {
@@ -17,6 +18,15 @@ stdenvNoCC.mkDerivation rec {
     sha256 = "sha256-afmQCOOZ1MwQkbZZNHYfq2+IRv2eOtYBrGVHzDEbUHw=";
   };
 
+  patches = lib.optional discordAlias [
+    # Needed until https://github.com/mlvzk/discocss/pull/17 gets merged
+    (fetchpatch {
+      name = "discocss-make-discord-target-binary-configurable.patch";
+      url = "https://github.com/mlvzk/discocss/commit/83b53f3d08cd1d448caa4aa77a4a19f2fdc2f523.patch";
+      sha256 = "sha256-T7OCmX2ZVcTSSp+nXVSNvOSB5IDg9dG5b/mL9kIemmk=";
+    })
+  ];
+
   dontBuild = true;
 
   nativeBuildInputs = [ makeWrapper ];
