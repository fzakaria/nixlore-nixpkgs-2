From: "milahu" <milahu@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] fix: actually fix the "invalid refspec" bug
Date: Tue, 24 Aug 2021 11:02:14 +0000
Message-ID: <135545.patch.7a9ba9cef938@nixpkgs.nixlore.dev>
In-Reply-To: <135545@nixpkgs.nixlore.dev>
References: <135545@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/135545/commits/7a9ba9cef938b48ea01c7d59060a434b34038442
X-GitHub-Login: milahu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/build-support/fetchgit/nix-prefetch-git | 6 ++----
 1 file changed, 2 insertions(+), 4 deletions(-)

diff --git a/pkgs/build-support/fetchgit/nix-prefetch-git b/pkgs/build-support/fetchgit/nix-prefetch-git
index 65baaf010412..e0ca6e7a9418 100755
--- a/pkgs/build-support/fetchgit/nix-prefetch-git
+++ b/pkgs/build-support/fetchgit/nix-prefetch-git
@@ -116,10 +116,8 @@ init_remote(){
 # Return the reference of an hash if it exists on the remote repository.
 ref_from_hash(){
     local hash=$1
-    ref=$(git ls-remote origin | sed -n "\,$hash\t, { s,\(.*\)\t\(.*\),\2,; p; q}")
-    # ref may be "ref" (foo-1.2.3) or "annotated ref" (peeled tag, foo-1.2.3^{})
-    if (echo "$ref" | grep '\^{}$' >/dev/null); then return; fi
-    echo "$ref"
+    git ls-remote origin | sed -n "\,$hash\t, { s,\(.*\)\t\(.*\),\2,; p; q}" | sed 's/\^{}$//'
+    # sed 's/\^{}$//': get tag from peeled tag
 }
 
 debug() {
