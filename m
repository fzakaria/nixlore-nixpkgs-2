From: "Erik Oosting" <erik99.oosting@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] Added a version check to nixos rebuild
Date: Fri, 26 Mar 2021 16:42:23 +0000
Message-ID: <117707.patch.1594d24015e8@nixpkgs.nixlore.dev>
In-Reply-To: <117707@nixpkgs.nixlore.dev>
References: <117707@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/117707/commits/1594d24015e8ae34fe926069d5f4728c85ec0e07
X-GitHub-Login: crazazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Before this patch, if /etc/nixos/flake.nix existed, nixos-rebuild would
try to use flakes even if you had an unsupported version of nix. we now
do an additional version check to see if nix can use flakes in the first
place.
---
 pkgs/os-specific/linux/nixos-rebuild/nixos-rebuild.sh | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/os-specific/linux/nixos-rebuild/nixos-rebuild.sh b/pkgs/os-specific/linux/nixos-rebuild/nixos-rebuild.sh
index 5874f334fedb..ac2efbf73001 100644
--- a/pkgs/os-specific/linux/nixos-rebuild/nixos-rebuild.sh
+++ b/pkgs/os-specific/linux/nixos-rebuild/nixos-rebuild.sh
@@ -261,7 +261,8 @@ fi
 
 # Use /etc/nixos/flake.nix if it exists. It can be a symlink to the
 # actual flake.
-if [[ -z $flake && -e /etc/nixos/flake.nix ]]; then
+# Also make sure we're using a new version of nix (not version 2.1, 2.2 or 2.3)
+if [[ -z $flake && -e /etc/nixos/flake.nix && -z $(nix --version | grep '2\.[1-3]')]]; then
     flake="$(dirname "$(readlink -f /etc/nixos/flake.nix)")"
 fi
 
