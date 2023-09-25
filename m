From: "Michael D. Adams" <adamsmd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Set pipefail and nounset in nixos-install.sh
Date: Mon, 25 Sep 2023 04:01:17 +0000
Message-ID: <257181.patch.f5268192d9aa@nixpkgs.nixlore.dev>
In-Reply-To: <257181@nixpkgs.nixlore.dev>
References: <257181@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/257181/commits/f5268192d9aab3ebf56db151fb90eee2c76e6151
X-GitHub-Login: adamsmd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Makes nixos-install.sh exit if there is an error when we resolve the
flake (e.g., if flake.nix contains an error).  Also prevents `$flake`
from being empty when this happens, which would cause the non-flake
branch to be incorrectly taken when we build the system configuration.
---
 nixos/modules/installer/tools/nixos-install.sh | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/installer/tools/nixos-install.sh b/nixos/modules/installer/tools/nixos-install.sh
index 4e42875c0365..55d96a9a4642 100755
--- a/nixos/modules/installer/tools/nixos-install.sh
+++ b/nixos/modules/installer/tools/nixos-install.sh
@@ -1,7 +1,7 @@
 #! @runtimeShell@
 # shellcheck shell=bash
 
-set -e
+set -euo pipefail
 shopt -s nullglob
 
 export PATH=@path@:$PATH
