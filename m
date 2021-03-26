From: "Erik Oosting" <erik99.oosting@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] fixed some issue with semi-colons
Date: Fri, 26 Mar 2021 16:42:24 +0000
Message-ID: <117707.patch.f98aa29438d1@nixpkgs.nixlore.dev>
In-Reply-To: <117707@nixpkgs.nixlore.dev>
References: <117707@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/117707/commits/f98aa29438d1470628324deaa75bc6892f5db867
X-GitHub-Login: crazazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/os-specific/linux/nixos-rebuild/nixos-rebuild.sh | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/os-specific/linux/nixos-rebuild/nixos-rebuild.sh b/pkgs/os-specific/linux/nixos-rebuild/nixos-rebuild.sh
index ac2efbf73001..c2f10ce2dff9 100644
--- a/pkgs/os-specific/linux/nixos-rebuild/nixos-rebuild.sh
+++ b/pkgs/os-specific/linux/nixos-rebuild/nixos-rebuild.sh
@@ -262,7 +262,7 @@ fi
 # Use /etc/nixos/flake.nix if it exists. It can be a symlink to the
 # actual flake.
 # Also make sure we're using a new version of nix (not version 2.1, 2.2 or 2.3)
-if [[ -z $flake && -e /etc/nixos/flake.nix && -z $(nix --version | grep '2\.[1-3]')]]; then
+if [[ -z $(nix --version | grep -o '2\.[1-3]') && -z $flake && -e /etc/nixos/flake.nix ]]; then
     flake="$(dirname "$(readlink -f /etc/nixos/flake.nix)")"
 fi
 
