From: "Thibault Gagnaux" <tgagnaux@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 05/17] colima: delete .git folder in postfetch when `leaveDotGit = true`
Date: Wed, 29 Jun 2022 06:23:09 +0000
Message-ID: <179522.patch.1e3ee1e83beb@nixpkgs.nixlore.dev>
In-Reply-To: <179522@nixpkgs.nixlore.dev>
References: <179522@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/179522/commits/1e3ee1e83beb46db4c051a377a1ac45bee3cb0f6
X-GitHub-Login: tricktron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Otherwise it may lead to non-deterministic behaviour.

Co-authored-by: j-k <dev@j-k.io>
---
 pkgs/applications/virtualization/colima/default.nix | 8 ++++++--
 1 file changed, 6 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/virtualization/colima/default.nix b/pkgs/applications/virtualization/colima/default.nix
index 56e48cb6ae04..b2c02e1549f7 100644
--- a/pkgs/applications/virtualization/colima/default.nix
+++ b/pkgs/applications/virtualization/colima/default.nix
@@ -18,9 +18,13 @@ buildGo118Module rec {
     owner = "abiosoft";
     repo = pname;
     rev = "v${version}";
-    sha256 = "6zF/tDWBirvDJ+l21UVzb/pAwRvLuPOpGnkLdmp6qU0=";
+    sha256 = "tieQOqcbTT6ODUEcLLwWUD7tDOAb6mklbUecjeVjhRc=";
     # We need the git revision
     leaveDotGit = true;
+    postFetch = ''
+       git -C $out rev-parse --short HEAD > $out/.git-revision
+       rm -rf $out/.git
+    '';
   };
 
   nativeBuildInputs = [ installShellFiles makeWrapper git openssl ];
@@ -31,7 +35,7 @@ buildGo118Module rec {
 
   buildPhase = ''
     runHook preBuild
-    make build VERSION=${version} REVISION=$(git rev-parse --short HEAD)
+    make build VERSION=${version} REVISION=$(cat .git-revision)
     runHook postBuild
   '';
 
