From: "Jules Aguillon" <jules@j3s.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] Escape paths
Date: Sat, 14 May 2022 17:25:35 +0000
Message-ID: <173059.patch.4acd65ce956a@nixpkgs.nixlore.dev>
In-Reply-To: <173059@nixpkgs.nixlore.dev>
References: <173059@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/173059/commits/4acd65ce956ab34ad6383d3bf5add34278060a18
X-GitHub-Login: Julow
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: pennae <82953136+pennae@users.noreply.github.com>
---
 pkgs/build-support/trivial-builders.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/build-support/trivial-builders.nix b/pkgs/build-support/trivial-builders.nix
index aab032928cc3..d6e49a93c58e 100644
--- a/pkgs/build-support/trivial-builders.nix
+++ b/pkgs/build-support/trivial-builders.nix
@@ -477,7 +477,7 @@ rec {
       cd $out
       ${lib.concatMapStrings (x: ''
           mkdir -p "$(dirname ${lib.escapeShellArg x.name})"
-          ln -s ${x.path} ${lib.escapeShellArg x.name}
+          ln -s ${lib.escapeShellArg "${x.path}"} ${lib.escapeShellArg x.name}
       '') entries}
     '';
 
