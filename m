From: "ryneeverett" <ryneeverett@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 7/8] nixos/firejail: Attempt to remove absolute paths
Date: Sat, 02 Jan 2021 08:36:09 +0000
Message-ID: <108204.patch.239db4bc7fba@nixpkgs.nixlore.dev>
In-Reply-To: <108204@nixpkgs.nixlore.dev>
References: <108204@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108204/commits/239db4bc7fba3bf478070bd96590cc8f04cef6ba
X-GitHub-Login: ryneeverett
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Given that no consensus was reached on #68035, it's probably best to try
to patch these than to fix upstream at this point.
---
 nixos/modules/programs/firejail.nix | 12 ++++++++++--
 1 file changed, 10 insertions(+), 2 deletions(-)

diff --git a/nixos/modules/programs/firejail.nix b/nixos/modules/programs/firejail.nix
index 52cc912aab37..f752fa2da807 100644
--- a/nixos/modules/programs/firejail.nix
+++ b/nixos/modules/programs/firejail.nix
@@ -43,8 +43,16 @@ let
       name = "firejail-" + pkg.name;
       paths = [ pkg ];
       postBuild = ''
-        [[ -d "$out/share/applications" ]] && grep -q -R Exec=/ "$out/share/applications" && \
-          >&2 echo -e "\033[1mERROR: ${pkg.name} desktop file cannot be firejailed because it specifies an absolute path to the unwrapped binary. Please use wrappedBinaries or better yet fix the ${pkg.name} desktop file in nixpkgs and/or upstream.\033[0m" && exit 1
+        for desktop in $(find "$out/share/applications/" -type l); do
+          olddesktop="$(realpath "$desktop")"
+          rm "$desktop"
+          cp "$olddesktop" "$desktop"
+          # Attempt to remove absolute path from Exec= of .desktop file because it points at the unwrapped binary.
+          grep -q -R Exec=/ "$desktop" && \
+            substituteInPlace "$desktop" --replace "${pkg}/bin/" ""
+          grep -q -R Exec=/ "$desktop" && \
+            >&2 echo -e "\033[1mERROR: ${pkg.name} desktop file cannot be firejailed because it specifies an absolute path to the unwrapped binary which could not be relativized.\033[0m" && exit 1
+        done
         for bin in $(find "$out/bin" -type l); do
           oldbin="$(realpath "$bin")"
           rm "$bin"
