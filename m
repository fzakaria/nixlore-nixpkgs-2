From: "Pol Dellaiera" <pol.dellaiera@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/6] Add temporary build step
Date: Tue, 08 Feb 2022 07:26:17 +0000
Message-ID: <158560.patch.e2eb33755227@nixpkgs.nixlore.dev>
In-Reply-To: <158560@nixpkgs.nixlore.dev>
References: <158560@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/158560/commits/e2eb337552279fdf649c58d73732d477de4309d5
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/interpreters/php/generic.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/interpreters/php/generic.nix b/pkgs/development/interpreters/php/generic.nix
index 644fff6bf958..34cdd2ad202a 100644
--- a/pkgs/development/interpreters/php/generic.nix
+++ b/pkgs/development/interpreters/php/generic.nix
@@ -321,7 +321,7 @@ let
           };
 
           # Temporary build step to debug an issue
-          postBuild = ''
+          checkPhase = ''
             make test TESTS='--show-diff tests/blacklist.phpt'
           '';
 
