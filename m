From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] manifest-tool: 2.0.6 -> 2.1.5
Date: Sun, 09 Apr 2023 17:39:01 +0000
Message-ID: <225468.patch.f26f7979b280@nixpkgs.nixlore.dev>
In-Reply-To: <225468@nixpkgs.nixlore.dev>
References: <225468@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/225468/commits/f26f7979b280788fb4aa9a89dfedd25b90fb2e43
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tools/manifest-tool/default.nix | 7 +++----
 1 file changed, 3 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/tools/manifest-tool/default.nix b/pkgs/development/tools/manifest-tool/default.nix
index 6282619535b9..c1e67e895149 100644
--- a/pkgs/development/tools/manifest-tool/default.nix
+++ b/pkgs/development/tools/manifest-tool/default.nix
@@ -9,15 +9,14 @@
 
 buildGoModule rec {
   pname = "manifest-tool";
-  version = "2.0.6";
-  gitCommit = "2ed9312726765567a84f2acc44a0c8a6e50f4b7a";
+  version = "2.1.5";
   modRoot = "v2";
 
   src = fetchFromGitHub {
     owner = "estesp";
     repo = "manifest-tool";
     rev = "v${version}";
-    sha256 = "sha256-oopk++IdNF6msxOszT0fKxQABgWKbaQZ2aNH9chqWU0=";
+    hash = "sha256-TCR8A35oETAZszrZFtNZulzCsh9UwGueTyHyYe+JQeI=";
     leaveDotGit = true;
     postFetch = ''
       git -C $out rev-parse HEAD > $out/.git-revision
@@ -30,7 +29,7 @@ buildGoModule rec {
   nativeBuildInputs = [ git ];
 
   preConfigure = ''
-    ldflags="-X main.gitCommit=$(cat .git-revision)"
+    ldflags="-X main.gitCommit=$(cat .git-revision) -X main.version=${version}"
   '';
 
   CGO_ENABLED = if stdenv.hostPlatform.isStatic then "0" else "1";
