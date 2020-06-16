From: "Philipp Riegger" <philipp@riegger.name>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] vscode-extensions.ms-vscode.Go: remove
Date: Tue, 16 Jun 2020 15:18:19 +0000
Message-ID: <90615.patch.1e20aa03e157@nixpkgs.nixlore.dev>
In-Reply-To: <90615@nixpkgs.nixlore.dev>
References: <90615@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/90615/commits/1e20aa03e1577a279394f4cdbbb185d526e29e2a
X-GitHub-Login: priegger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

According to the README.md:

"This is the new home for the VS Code Go extension. We just migrated
from Microsoft/vscode-go. Learn more about our move on the Go blog."

See also: https://blog.golang.org/vscode-go.
---
 pkgs/misc/vscode-extensions/default.nix | 13 +------------
 1 file changed, 1 insertion(+), 12 deletions(-)

diff --git a/pkgs/misc/vscode-extensions/default.nix b/pkgs/misc/vscode-extensions/default.nix
index 5b0a93914453..d523e334018c 100644
--- a/pkgs/misc/vscode-extensions/default.nix
+++ b/pkgs/misc/vscode-extensions/default.nix
@@ -153,18 +153,6 @@ let
         };
       };
 
-      ms-vscode.Go = buildVscodeMarketplaceExtension {
-        mktplcRef = {
-          name = "Go";
-          publisher = "ms-vscode";
-          version = "0.11.7";
-          sha256 = "1l6jjdfivw1pn9y4d4i7zf80ls1k1b0ap1d828ah57ad3bgmyqfi";
-        };
-        meta = {
-          license = stdenv.lib.licenses.mit;
-        };
-      };
-
       ms-vscode.cpptools = callPackage ./cpptools {};
 
       ms-vscode-remote.remote-ssh = callPackage ./remote-ssh {};
@@ -260,6 +248,7 @@ let
     } // lib.optionalAttrs (config.allowAliases or true) (
     with self; {
       # aliases
+      ms-vscode.Go = golang.Go;
     }
   );
 in
