From: "lucasew" <lucas59356@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 8/9] flet-client-flutter: add update script
Date: Mon, 28 Aug 2023 02:08:24 +0000
Message-ID: <251877.patch.555019e17879@nixpkgs.nixlore.dev>
In-Reply-To: <251877@nixpkgs.nixlore.dev>
References: <251877@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/251877/commits/555019e17879a76b70f3dd565527dee27e02ae3e
X-GitHub-Login: lucasew
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: lucasew <lucas59356@gmail.com>
---
 pkgs/applications/misc/flet-client-flutter/default.nix | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/pkgs/applications/misc/flet-client-flutter/default.nix b/pkgs/applications/misc/flet-client-flutter/default.nix
index efcea57459a40..21454b0090cf5 100644
--- a/pkgs/applications/misc/flet-client-flutter/default.nix
+++ b/pkgs/applications/misc/flet-client-flutter/default.nix
@@ -6,13 +6,13 @@
 , libunwind
 , makeWrapper
 , orc
+, nix-update-script
 }:
 
 flutter.buildFlutterApplication rec {
   pname = "flet-client-flutter";
   version = "0.7.4";
 
-
   src = fetchFromGitHub {
     owner = "flet-dev";
     repo = "flet";
@@ -38,6 +38,8 @@ flutter.buildFlutterApplication rec {
     orc
   ];
 
+  passthru.updateScript = nix-update-script { };
+
   meta = {
     description = "A framework that enables you to easily build realtime web, mobile, and desktop apps in Python. The frontend part.";
     homepage = "https://flet.dev/";
