From: "alyaeanyx" <alexandra.hollmeier@mailbox.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos-rebuild: expose -L flag
Date: Tue, 11 Jan 2022 11:01:25 +0000
Message-ID: <154514.patch.24367cf8275a@nixpkgs.nixlore.dev>
In-Reply-To: <154514@nixpkgs.nixlore.dev>
References: <154514@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/154514/commits/24367cf8275afd0cc324e2b827364955efd69e45
X-GitHub-Login: cyclic-pentane
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

nixos-rebuild: fix indentation
---
 pkgs/os-specific/linux/nixos-rebuild/nixos-rebuild.sh | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/os-specific/linux/nixos-rebuild/nixos-rebuild.sh b/pkgs/os-specific/linux/nixos-rebuild/nixos-rebuild.sh
index 1de783a55930..c7e4a4f6725f 100755
--- a/pkgs/os-specific/linux/nixos-rebuild/nixos-rebuild.sh
+++ b/pkgs/os-specific/linux/nixos-rebuild/nixos-rebuild.sh
@@ -107,9 +107,12 @@ while [ "$#" -gt 0 ]; do
         ;;
       --flake)
         flake="$1"
-        flakeFlags=(--extra-experimental-features 'nix-command flakes')
+        flakeFlags+=(--extra-experimental-features 'nix-command flakes')
         shift 1
         ;;
+      -L)
+        flakeFlags+=("$i")
+        ;;
       --recreate-lock-file|--no-update-lock-file|--no-write-lock-file|--no-registries|--commit-lock-file)
         lockFlags+=("$i")
         ;;
