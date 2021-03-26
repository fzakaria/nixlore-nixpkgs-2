From: "Erik Oosting" <erik99.oosting@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] make sure that we are looking for a major+minor version
Date: Fri, 26 Mar 2021 16:42:25 +0000
Message-ID: <117707.patch.2af2bf2c801a@nixpkgs.nixlore.dev>
In-Reply-To: <117707@nixpkgs.nixlore.dev>
References: <117707@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/117707/commits/2af2bf2c801afb52b8cbb0c0cefa9ed819c43716
X-GitHub-Login: crazazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Previously, nixos-rebuild would mistakenly assume an old version in the
case nix hits 3.2.{1,2,3}
---
 pkgs/os-specific/linux/nixos-rebuild/nixos-rebuild.sh | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/os-specific/linux/nixos-rebuild/nixos-rebuild.sh b/pkgs/os-specific/linux/nixos-rebuild/nixos-rebuild.sh
index c2f10ce2dff9..6104bc0a9434 100644
--- a/pkgs/os-specific/linux/nixos-rebuild/nixos-rebuild.sh
+++ b/pkgs/os-specific/linux/nixos-rebuild/nixos-rebuild.sh
@@ -262,7 +262,7 @@ fi
 # Use /etc/nixos/flake.nix if it exists. It can be a symlink to the
 # actual flake.
 # Also make sure we're using a new version of nix (not version 2.1, 2.2 or 2.3)
-if [[ -z $(nix --version | grep -o '2\.[1-3]') && -z $flake && -e /etc/nixos/flake.nix ]]; then
+if [[ -z $(nix --version | grep -o '2\.[1-3]\.') && -z $flake && -e /etc/nixos/flake.nix ]]; then
     flake="$(dirname "$(readlink -f /etc/nixos/flake.nix)")"
 fi
 
