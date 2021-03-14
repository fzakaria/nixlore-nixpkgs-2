From: "locallycompact" <dan.firth@homotopic.tech>
To: nixpkgs@nixlore.dev
Subject: [PATCH 7/8] Update pkgs/development/ocaml-modules/luv/default.nix
Date: Sun, 14 Mar 2021 11:11:14 +0000
Message-ID: <116302.patch.e26a38901798@nixpkgs.nixlore.dev>
In-Reply-To: <116302@nixpkgs.nixlore.dev>
References: <116302@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/116302/commits/e26a389017982e3cae9dd5d1c56e01218b355bf9
X-GitHub-Login: locallycompact
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: sterni <sternenseemann@systemli.org>
---
 pkgs/development/ocaml-modules/luv/default.nix | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/pkgs/development/ocaml-modules/luv/default.nix b/pkgs/development/ocaml-modules/luv/default.nix
index a6c28f390440..650dd76b5e47 100644
--- a/pkgs/development/ocaml-modules/luv/default.nix
+++ b/pkgs/development/ocaml-modules/luv/default.nix
@@ -10,6 +10,14 @@ buildDunePackage rec {
     sha256 = "119nv250fsadvrs94nwzk7qvlwr0kvcpkbwcmfkh13byg8nhkn1m";
   };
 
+  postConfigure = ''
+    for f in src/c/vendor/configure/{ltmain.sh,configure}; do
+      substituteInPlace "$f" --replace /usr/bin/file file
+    done
+  '';
+
+  nativeBuildInputs = [ file ];
+  
   propagatedBuildInputs = [ ctypes result ];
 
   meta = with lib; {
