From: "Sandro" <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] Apply suggestions from code review
Date: Sun, 28 Aug 2022 09:16:27 +0000
Message-ID: <188584.patch.d4742adab51c@nixpkgs.nixlore.dev>
In-Reply-To: <188584@nixpkgs.nixlore.dev>
References: <188584@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/188584/commits/d4742adab51c8a4b314d4c27d422bcd68eac54dd
X-GitHub-Login: dit7ya
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/nosql/ferretdb/default.nix | 10 ++++------
 1 file changed, 4 insertions(+), 6 deletions(-)

diff --git a/pkgs/servers/nosql/ferretdb/default.nix b/pkgs/servers/nosql/ferretdb/default.nix
index edf8350e6c52..f7c4cc434af9 100644
--- a/pkgs/servers/nosql/ferretdb/default.nix
+++ b/pkgs/servers/nosql/ferretdb/default.nix
@@ -13,18 +13,16 @@ buildGoModule rec {
     sha256 = "sha256-WSdscZ1/Dix83RE95Iv61rdaSBWx1GMi6qOIPNus+ZI=";
   };
 
+  postPatch = ''
+    echo ${version} > internal/util/version/gen/version.txt
+  '';
+
   vendorSha256 = "sha256-fGmGE08w9w2QnBVdMZ2IKo8Zq3euJGCBVTTHNKYFY3U=";
 
   CGO_ENABLED = 0;
 
   subPackages = [ "cmd/ferretdb" ];
 
-  # We cannot run the `go generate` command since it requires full git history
-  # (deepClone and leaveDotGit does not seem to help)
-  preBuild = ''
-    echo ${version} > internal/util/version/gen/version.txt
-  '';
-
   meta = with lib; {
     description = "A truly Open Source MongoDB alternative";
     homepage = "https://github.com/FerretDB/FerretDB";
