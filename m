From: "Rick van Schijndel" <Mindavi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] feedbackd: comment that optional devdoc depends on gir
Date: Thu, 02 Jun 2022 20:14:50 +0000
Message-ID: <175998.patch.56651dbdda39@nixpkgs.nixlore.dev>
In-Reply-To: <175998@nixpkgs.nixlore.dev>
References: <175998@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/175998/commits/56651dbdda39919718f4d2fbe3f6b2e3bdd89207
X-GitHub-Login: Mindavi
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
