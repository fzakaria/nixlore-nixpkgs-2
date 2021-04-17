From: "Sandro" <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] Apply suggestions from code review
Date: Sat, 17 Apr 2021 13:55:07 +0000
Message-ID: <119709.patch.881f3f44429e@nixpkgs.nixlore.dev>
In-Reply-To: <119709@nixpkgs.nixlore.dev>
References: <119709@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119709/commits/881f3f44429e6f1322be5cc1ad816756538937f3
X-GitHub-Login: mrVanDalo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Christoph Neidahl <christoph.neidahl@gmail.com>
---
 pkgs/applications/graphics/pixelnuke/default.nix | 3 ++-
 pkgs/top-level/all-packages.nix                  | 2 +-
 2 files changed, 3 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/graphics/pixelnuke/default.nix b/pkgs/applications/graphics/pixelnuke/default.nix
index 4cb395d38bfb..4cb2440cb8ee 100644
--- a/pkgs/applications/graphics/pixelnuke/default.nix
+++ b/pkgs/applications/graphics/pixelnuke/default.nix
@@ -11,9 +11,10 @@ stdenv.mkDerivation {
     sha256 = "03dp0p00chy00njl4w02ahxqiwqpjsrvwg8j4yi4dgckkc3gbh40";
   };
 
-  buildInputs = [ libevent glew glfw ];
   sourceRoot = "source/pixelnuke";
 
+  buildInputs = [ libevent glew glfw ];
+
   installPhase = ''
     install -Dm755 ./pixelnuke $out/bin/pixelnuke
   '';
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 6f6a3c19ea6d..7c8cc7bf835a 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -23577,7 +23577,7 @@ in
       '' + (drv.postInstall or "");
     });
 
-  pixelnuke = callPackage ../applications/graphics/pixelnuke {};
+  pixelnuke = callPackage ../applications/graphics/pixelnuke { };
 
   slack = callPackage ../applications/networking/instant-messengers/slack { };
 
