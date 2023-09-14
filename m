From: "apfelkuchen06" <apfelkuchen@hrnz.li>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] feh: 3.9 -> 3.10
Date: Thu, 14 Sep 2023 15:47:25 +0000
Message-ID: <255138.patch.108a1e2d911d@nixpkgs.nixlore.dev>
In-Reply-To: <255138@nixpkgs.nixlore.dev>
References: <255138@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/255138/commits/108a1e2d911dce9ab468a15a415065d7b64cecd2
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 1dc01ca1cbb282f35b36652fc5efbf852f965fb5)
---
 pkgs/applications/graphics/feh/default.nix | 10 ++--------
 1 file changed, 2 insertions(+), 8 deletions(-)

diff --git a/pkgs/applications/graphics/feh/default.nix b/pkgs/applications/graphics/feh/default.nix
index afa7234446d9..5ca19d5b41a1 100644
--- a/pkgs/applications/graphics/feh/default.nix
+++ b/pkgs/applications/graphics/feh/default.nix
@@ -5,21 +5,15 @@
 
 stdenv.mkDerivation rec {
   pname = "feh";
-  version = "3.9";
+  version = "3.10";
 
   src = fetchFromGitHub {
     owner = "derf";
     repo = pname;
     rev = version;
-    sha256 = "sha256-rgNC4M1TJ5EPeWmVHVzgaxTGLY7CYQf7uOsOn5bkwKE=";
+    hash = "sha256-9NJ6zgQHcFJPmRlqJuCMXcKjLvDPUG+QvKGTJlWvWK4=";
   };
 
-  postPatch = ''
-    substituteInPlace test/feh.t \
-      --replace "WARNING:" "WARNING: While loading" \
-      --replace "Does not look like an image \(magic bytes missing\)" "Unknown error \(15\)"
-  '';
-
   outputs = [ "out" "man" "doc" ];
 
   nativeBuildInputs = [ makeWrapper ];
