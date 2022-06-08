From: "Rick van Schijndel" <Mindavi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] feedbackd: comment that optional devdoc depends on gir
Date: Wed, 08 Jun 2022 19:08:07 +0000
Message-ID: <176942.patch.77b752743fba@nixpkgs.nixlore.dev>
In-Reply-To: <176942@nixpkgs.nixlore.dev>
References: <176942@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/176942/commits/77b752743fba61b04a5e3679cf9a3947972c49e8
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Sandro <sandro.jaeckel@gmail.com>
(cherry picked from commit 56651dbdda39919718f4d2fbe3f6b2e3bdd89207)
---
 pkgs/applications/misc/feedbackd/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/applications/misc/feedbackd/default.nix b/pkgs/applications/misc/feedbackd/default.nix
index b13bde486222..71b75b350e6e 100644
--- a/pkgs/applications/misc/feedbackd/default.nix
+++ b/pkgs/applications/misc/feedbackd/default.nix
@@ -33,6 +33,7 @@ stdenv.mkDerivation rec {
   version = "0.0.0+git20211018";
 
   outputs = [ "out" "dev" ]
+    # remove if cross-compiling gobject-introspection works
     ++ lib.optionals (stdenv.buildPlatform == stdenv.hostPlatform) [ "devdoc" ];
 
   src = fetchFromGitLab {
