From: "sternenseemann" <sternenseemann@systemli.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/6] gnatinspect, gnatcoll-db2ada: drop gnatcoll- prefix from pname
Date: Sun, 13 Nov 2022 13:20:39 +0000
Message-ID: <201026.patch.ad3c52bf07a1@nixpkgs.nixlore.dev>
In-Reply-To: <201026@nixpkgs.nixlore.dev>
References: <201026@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/201026/commits/ad3c52bf07a1c1295840fe3311cd53c390a6ab39
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/ada/gnatcoll/db.nix | 6 +++++-
 1 file changed, 5 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/libraries/ada/gnatcoll/db.nix b/pkgs/development/libraries/ada/gnatcoll/db.nix
index c064ff277de5..6b4ce3677d1f 100644
--- a/pkgs/development/libraries/ada/gnatcoll/db.nix
+++ b/pkgs/development/libraries/ada/gnatcoll/db.nix
@@ -50,7 +50,11 @@ let
 in
 
 stdenv.mkDerivation rec {
-  pname = "gnatcoll-${component}";
+  # executables don't adhere to the string gnatcoll-* scheme
+  pname =
+    if onlyExecutable
+    then builtins.replaceStrings [ "_" ] [ "-" ] component
+    else "gnatcoll-${component}";
   version = "23.0.0";
 
   src = fetchFromGitHub {
