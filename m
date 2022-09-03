From: "Danny Bautista" <mail@pyrolagus.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] wofi-emoji: fix no emoji data
Date: Sat, 03 Sep 2022 14:22:32 +0000
Message-ID: <189609.patch.41062be05bcb@nixpkgs.nixlore.dev>
In-Reply-To: <189609@nixpkgs.nixlore.dev>
References: <189609@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/189609/commits/41062be05bcb5fbeaaee986007764b1f7dea405a
X-GitHub-Login: PyroLagus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As it was, the postPatch phase didn't correctly patch the emoji data into the wofi-emoji script, because the emoji-en-US.json wasn't in the build directory. Now the postPatch phase uses the absolute path to said file in the nix store.
---
 pkgs/applications/misc/wofi-emoji/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/misc/wofi-emoji/default.nix b/pkgs/applications/misc/wofi-emoji/default.nix
index cef747d554f9..573416adf50f 100644
--- a/pkgs/applications/misc/wofi-emoji/default.nix
+++ b/pkgs/applications/misc/wofi-emoji/default.nix
@@ -7,7 +7,7 @@ let emojiJSON = fetchurl {
 in
 stdenv.mkDerivation rec {
   pname = "wofi-emoji";
-  version = "unstable-2022-08-19";
+  version = "unstable-2022-09-03";
 
   src = fetchFromGitHub {
     owner = "dln";
@@ -21,7 +21,7 @@ stdenv.mkDerivation rec {
 
   postPatch = ''
     substituteInPlace build.sh \
-      --replace 'curl ${emojiJSON.url}' 'cat emoji-en-US.json'
+      --replace 'curl ${emojiJSON.url}' 'cat ${emojiJSON}'
   '';
 
   buildPhase = ''
