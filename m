From: "Alexander Schmolck" <a.schmolck+git@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nix-info: fix nix-info --help to exit 0
Date: Sun, 30 Apr 2023 12:18:16 +0000
Message-ID: <229113.patch.eb811a6ee0ca@nixpkgs.nixlore.dev>
In-Reply-To: <229113@nixpkgs.nixlore.dev>
References: <229113@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/229113/commits/eb811a6ee0ca939df84a8f87934a06065eb15cae
X-GitHub-Login: aschmolck
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Previously, --help and -h were treated like an invalid argument.
---
 pkgs/tools/nix/info/info.sh | 11 ++++++++---
 1 file changed, 8 insertions(+), 3 deletions(-)

diff --git a/pkgs/tools/nix/info/info.sh b/pkgs/tools/nix/info/info.sh
index 6ec827350469..15bed4af74d4 100755
--- a/pkgs/tools/nix/info/info.sh
+++ b/pkgs/tools/nix/info/info.sh
@@ -51,9 +51,14 @@ Options:
  -d, --debug      debug mode
 
 EOF
-            exit 1
-            ;;
-
+            case "${1:-}" in
+                -h|--help)
+                    exit 0
+                    ;;
+                *)
+                    exit 1
+                    ;;
+            esac
     esac
 done
 
