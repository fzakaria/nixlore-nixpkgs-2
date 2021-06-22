From: "Kevin Amado" <kamadorueda@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/7] vscode-extensions.4ops.terraform: 0.2.1 -> 0.2.2
Date: Tue, 22 Jun 2021 02:58:48 +0000
Message-ID: <127741.patch.1398a7dd745c@nixpkgs.nixlore.dev>
In-Reply-To: <127741@nixpkgs.nixlore.dev>
References: <127741@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/127741/commits/1398a7dd745c67c885ea7e18476601f857a0922b
X-GitHub-Login: kamadorueda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/misc/vscode-extensions/sources.nix              | 4 ++--
 pkgs/misc/vscode-extensions/update_installed_exts.sh | 2 +-
 2 files changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/misc/vscode-extensions/sources.nix b/pkgs/misc/vscode-extensions/sources.nix
index ca470a33a5f7..ed70d5efad05 100644
--- a/pkgs/misc/vscode-extensions/sources.nix
+++ b/pkgs/misc/vscode-extensions/sources.nix
@@ -2,8 +2,8 @@
   "4ops.terraform" = {
     name = "terraform";
     publisher = "4ops";
-    sha256 = "196026a89pizj8p0hqdgkyllj2spx2qwpynsaqjq17s8v15vk5dg";
-    version = "0.2.1";
+    sha256 = "1f62sck05gvjp7bb6zv34mdbk57y0c9h1av9kp62vjfqggv4zdpf";
+    version = "0.2.2";
   };
   "CoenraadS.bracket-pair-colorizer-2" = {
     name = "bracket-pair-colorizer-2";
diff --git a/pkgs/misc/vscode-extensions/update_installed_exts.sh b/pkgs/misc/vscode-extensions/update_installed_exts.sh
index 949b97e9a6a4..5c58810ea3c8 100755
--- a/pkgs/misc/vscode-extensions/update_installed_exts.sh
+++ b/pkgs/misc/vscode-extensions/update_installed_exts.sh
@@ -68,7 +68,7 @@ do
     OWNER=$(echo "$i" | cut -d. -f1)
     EXT=$(echo "$i" | cut -d. -f2)
 
-    ref=$(get_vsixpkg "$OWNER" "$EXT")
+    ref=$(get_vsixpkg "$OWNER" "$EXT") || continue
     echo "$ref"
     if test -v UPDATE_SOURCES; then
         if ! from=$(nix-instantiate --eval --expr "(import ./sources.nix).\"$i\".version") 2>&1 1>/dev/null; then
