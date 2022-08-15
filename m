From: "Winter" <winter@winter.cafe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] git: actually add fetchgit tests to passthru.tests
Date: Mon, 15 Aug 2022 02:49:08 +0000
Message-ID: <186741.patch.2bc453a25af3@nixpkgs.nixlore.dev>
In-Reply-To: <186741@nixpkgs.nixlore.dev>
References: <186741@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/186741/commits/2bc453a25af34f4ecf8a4f798b146d6450786e1a
X-GitHub-Login: winterqt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Nested attrsets don't get built when running `nix-build -A git.tests`, so we use the update operator to add the attributes from `tests.fetchgit` to `passthru.tests`.
---
 .../version-management/git-and-tools/git/default.nix           | 3 +--
 1 file changed, 1 insertion(+), 2 deletions(-)

diff --git a/pkgs/applications/version-management/git-and-tools/git/default.nix b/pkgs/applications/version-management/git-and-tools/git/default.nix
index 9cab44840d4a..3fd055e7148c 100644
--- a/pkgs/applications/version-management/git-and-tools/git/default.nix
+++ b/pkgs/applications/version-management/git-and-tools/git/default.nix
@@ -375,8 +375,7 @@ stdenv.mkDerivation (finalAttrs: {
         doInstallCheck = true;
       });
       buildbot-integration = nixosTests.buildbot;
-      inherit (tests) fetchgit;
-    };
+    } // tests.fetchgit;
   };
 
   meta = {
