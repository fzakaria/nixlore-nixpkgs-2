From: "Felix Tenley" <dev@felschr.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/etebase-server: do not prompt for input during automatic upgrade
Date: Fri, 16 Apr 2021 10:39:32 +0000
Message-ID: <119605.patch.32b8a2ead53d@nixpkgs.nixlore.dev>
In-Reply-To: <119605@nixpkgs.nixlore.dev>
References: <119605@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119605/commits/32b8a2ead53d64609a7aeca310efb950a745ab4f
X-GitHub-Login: felschr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/misc/etebase-server.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/nixos/modules/services/misc/etebase-server.nix b/nixos/modules/services/misc/etebase-server.nix
index 32a5a3ad8bd4..b6bd6e9fd37b 100644
--- a/nixos/modules/services/misc/etebase-server.nix
+++ b/nixos/modules/services/misc/etebase-server.nix
@@ -192,8 +192,8 @@ in
         # Auto-migrate on first run or if the package has changed
         versionFile="${cfg.dataDir}/src-version"
         if [[ $(cat "$versionFile" 2>/dev/null) != ${pkgs.etebase-server} ]]; then
-          ${pythonEnv}/bin/etebase-server migrate
-          ${pythonEnv}/bin/etebase-server collectstatic
+          ${pythonEnv}/bin/etebase-server migrate --no-input
+          ${pythonEnv}/bin/etebase-server collectstatic --no-input --clear
           echo ${pkgs.etebase-server} > "$versionFile"
         fi
       '';
