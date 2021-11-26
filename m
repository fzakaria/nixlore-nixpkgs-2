From: "Victor Engmark" <victor@engmark.name>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] nixos/installer: Use `-n` instead of `! -z`
Date: Fri, 26 Nov 2021 06:05:03 +0000
Message-ID: <147456.patch.c9a7385997ef@nixpkgs.nixlore.dev>
In-Reply-To: <147456@nixpkgs.nixlore.dev>
References: <147456@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/147456/commits/c9a7385997ef1385d13fe845be4e48960b939268
X-GitHub-Login: l0b0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

See <https://github.com/koalaman/shellcheck/wiki/SC2236>.
---
 .../modules/installer/tools/nixos-build-vms/nixos-build-vms.sh  | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/installer/tools/nixos-build-vms/nixos-build-vms.sh b/nixos/modules/installer/tools/nixos-build-vms/nixos-build-vms.sh
index ed167b389d03..a2ae3105b00c 100644
--- a/nixos/modules/installer/tools/nixos-build-vms/nixos-build-vms.sh
+++ b/nixos/modules/installer/tools/nixos-build-vms/nixos-build-vms.sh
@@ -30,7 +30,7 @@ while [ $# -gt 0 ]; do
         nixBuildArgs+=("--option" "$1" "$2"); shift
         ;;
       *)
-        if [ ! -z "$networkExpr" ]; then
+        if [ -n "$networkExpr" ]; then
           echo "Network expression already set!"
           showUsage
           exit 1
