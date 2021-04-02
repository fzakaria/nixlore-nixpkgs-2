From: "Vincent Laporte" <Vincent.Laporte@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 002/100] cryptoverif: fix search for default library
Date: Fri, 02 Apr 2021 16:25:39 +0000
Message-ID: <118337.patch.e2e5632d48a5@nixpkgs.nixlore.dev>
In-Reply-To: <118337@nixpkgs.nixlore.dev>
References: <118337@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/118337/commits/e2e5632d48a577724d47d4cc90232d82677e9303
X-GitHub-Login: Lucus16
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit b49a3fb8521706bb9ae9d2bfae4c7008ff649941)
---
 pkgs/applications/science/logic/cryptoverif/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/science/logic/cryptoverif/default.nix b/pkgs/applications/science/logic/cryptoverif/default.nix
index 28295ea28922..98d0a2637a7e 100644
--- a/pkgs/applications/science/logic/cryptoverif/default.nix
+++ b/pkgs/applications/science/logic/cryptoverif/default.nix
@@ -15,7 +15,7 @@ stdenv.mkDerivation rec {
   ** from under $out/libexec. By default, it expects to find the files
   ** in $CWD which doesn't work. */
   patchPhase = ''
-    substituteInPlace ./src/settings.ml \
+    substituteInPlace ./src/syntax.ml \
       --replace \"default\" \"$out/libexec/default\"
   '';
 
