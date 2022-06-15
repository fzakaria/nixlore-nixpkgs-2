From: "Rick van Schijndel" <Mindavi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 057/100] feedbackd: comment that optional devdoc depends on gir
Date: Wed, 15 Jun 2022 14:20:30 +0000
Message-ID: <177765.patch.56651dbdda39@nixpkgs.nixlore.dev>
In-Reply-To: <177765@nixpkgs.nixlore.dev>
References: <177765@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/177765/commits/56651dbdda39919718f4d2fbe3f6b2e3bdd89207
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Sandro <sandro.jaeckel@gmail.com>
---
 pkgs/applications/misc/feedbackd/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/applications/misc/feedbackd/default.nix b/pkgs/applications/misc/feedbackd/default.nix
index 2a4db6b10e47..ad1660173159 100644
--- a/pkgs/applications/misc/feedbackd/default.nix
+++ b/pkgs/applications/misc/feedbackd/default.nix
@@ -33,6 +33,7 @@ stdenv.mkDerivation rec {
   version = "0.0.0+git20220520";
 
   outputs = [ "out" "dev" ]
+    # remove if cross-compiling gobject-introspection works
     ++ lib.optionals (stdenv.buildPlatform == stdenv.hostPlatform) [ "devdoc" ];
 
   src = fetchFromGitLab {
