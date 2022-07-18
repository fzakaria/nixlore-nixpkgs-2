From: "aiotter" <git@aiotter.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/8] ble.sh: use nix-env inside self-updater
Date: Mon, 18 Jul 2022 15:17:38 +0000
Message-ID: <181963.patch.f763f1ca170d@nixpkgs.nixlore.dev>
In-Reply-To: <181963@nixpkgs.nixlore.dev>
References: <181963@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/181963/commits/f763f1ca170d344b8a411d108977f9460ba33ec8
X-GitHub-Login: aiotter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/shells/bash/blesh/default.nix | 27 +++++----------------------
 1 file changed, 5 insertions(+), 22 deletions(-)

diff --git a/pkgs/shells/bash/blesh/default.nix b/pkgs/shells/bash/blesh/default.nix
index b4e3f571b781..518bb9df485d 100644
--- a/pkgs/shells/bash/blesh/default.nix
+++ b/pkgs/shells/bash/blesh/default.nix
@@ -35,28 +35,11 @@ stdenvNoCC.mkDerivation rec {
     _ble_base_package_type=nix
 
     function ble/base/package:nix/update {
-      local rev=\$(${curl}/bin/curl -sL 'https://api.github.com/repos/akinomyoga/ble.sh/branches/master' | ${jq}/bin/jq -r '.commit.sha')
-      [[ "\$rev" == "${src.rev}" ]] && return 6
-
-      # We use fetchgit here, because nix-prefetch's fetchFromGitHub is broken
-      local hash="\$(${nix-prefetch}/bin/nix-prefetch fetchgit --url 'https://github.com/akinomyoga/ble.sh.git' --branchName master --rev \$rev --leaveDotGit --fetchSubmodules 2>/dev/null)"
-
-      cat <<STDERR >/dev/stderr
-    You cannot update ble.sh to the latest version with Nix.
-    The latest ble.sh from master branch can be installed by overriding nixpkgs like following.
-
-      pkgs.ble-sh.overrideAttrs (_: {
-        src = pkgs.fetchFromGitHub {
-          owner = "akinomyoga";
-          repo = "ble.sh";
-          rev = "\$rev";
-          hash = "\$hash";
-          fetchSubmodules = true;
-          leaveDotGit = true;
-        };
-      });
-    STDERR
-      return 1
+      if ! nix-env --query ble.sh >/dev/null 2>&1; then
+        echo "Upgrade nix and rebuild the system to update ble.sh" >/dev/stderr
+        return 1
+      fi
+      nix-env --upgrade --attr nixpkgs.blesh
     }
     SCRIPT
   '';
