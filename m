From: "Guillaume Girol" <symphorien+git@xlumurb.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ocamlPackages.findlib: explain how to bypass the dep conflict detection
Date: Thu, 02 Feb 2023 19:36:23 +0000
Message-ID: <214239.patch.72e0ac1bb86f@nixpkgs.nixlore.dev>
In-Reply-To: <214239@nixpkgs.nixlore.dev>
References: <214239@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/214239/commits/72e0ac1bb86f3d31be4337fbd5595d5d490a9160
X-GitHub-Login: symphorien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Inspired by https://github.com/NixOS/nixpkgs/pull/205646#issuecomment-1412713324
---
 pkgs/development/tools/ocaml/findlib/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/tools/ocaml/findlib/default.nix b/pkgs/development/tools/ocaml/findlib/default.nix
index f48ce5abf3f4..bcadfbc660ad 100644
--- a/pkgs/development/tools/ocaml/findlib/default.nix
+++ b/pkgs/development/tools/ocaml/findlib/default.nix
@@ -50,6 +50,7 @@ stdenv.mkDerivation rec {
       if [[ -n "$conflict" ]]; then
         echo "Conflicting ocaml packages detected";
         echo "$conflict"
+        echo "Set dontDetectOcamlConflicts to false to disable this check."
         exit 1
       fi
     }
