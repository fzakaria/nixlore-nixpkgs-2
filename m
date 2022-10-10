From: "adisbladis" <adisbladis@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixopsUnstable: remove hacky override of pythonOutputDistPhase
Date: Mon, 10 Oct 2022 02:44:56 +0000
Message-ID: <195313.patch.1d8fe07ab9a4@nixpkgs.nixlore.dev>
In-Reply-To: <195313@nixpkgs.nixlore.dev>
References: <195313@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/195313/commits/1d8fe07ab9a46998429782a18d8c5fba0aa55184
X-GitHub-Login: adisbladis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

poetry2nix is completely opting out of this hook and hence it's a non-issue.
---
 pkgs/applications/networking/cluster/nixops/default.nix | 5 -----
 1 file changed, 5 deletions(-)

diff --git a/pkgs/applications/networking/cluster/nixops/default.nix b/pkgs/applications/networking/cluster/nixops/default.nix
index ab7afa921c82..a3ad35a4eabe 100644
--- a/pkgs/applications/networking/cluster/nixops/default.nix
+++ b/pkgs/applications/networking/cluster/nixops/default.nix
@@ -64,11 +64,6 @@ let
 
               html=$(mktemp -d)
               sphinx-build -b html -d $doc_cache doc/ $out/share/nixops/doc
-
-              # Override buggy nixpkgs function
-              pythonOutputDistPhase() {
-                echo "no-op output dist phase"
-              }
             '';
 
           };
