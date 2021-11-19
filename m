From: "Victor Engmark" <victor@engmark.name>
To: nixpkgs@nixlore.dev
Subject: [PATCH 045/100] dwarf-fortress: Indicate shell to ShellCheck
Date: Fri, 19 Nov 2021 09:45:56 +0000
Message-ID: <146601.patch.b8d903247c19@nixpkgs.nixlore.dev>
In-Reply-To: <146601@nixpkgs.nixlore.dev>
References: <146601@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/146601/commits/b8d903247c197957bfa375da5c43aa3ce9d8f3b4
X-GitHub-Login: l0b0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

ShellCheck SC1008.
---
 pkgs/games/dwarf-fortress/themes/update.sh | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/games/dwarf-fortress/themes/update.sh b/pkgs/games/dwarf-fortress/themes/update.sh
index 1b652bf49943..99916c586501 100755
--- a/pkgs/games/dwarf-fortress/themes/update.sh
+++ b/pkgs/games/dwarf-fortress/themes/update.sh
@@ -1,5 +1,6 @@
 #!/usr/bin/env nix-shell
 #! nix-shell -i bash -p jq nix coreutils curl nix-prefetch-git
+# shellcheck shell=bash
 
 curl "https://api.github.com/users/dfgraphics/repos" | jq -r '.[].name | ascii_downcase' | while read repo; do
     version="$(curl "https://api.github.com/repos/DFgraphics/${repo}/releases/latest" | jq -r .tag_name)"
