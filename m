From: "John Ericson" <John.Ericson@Obsidian.Systems>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gnu-efi: Allow clang build
Date: Fri, 14 Oct 2022 13:32:12 +0000
Message-ID: <195974.patch.55918a034f2e@nixpkgs.nixlore.dev>
In-Reply-To: <195974@nixpkgs.nixlore.dev>
References: <195974@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/195974/commits/55918a034f2ee85c6ed306d8fce77842db558127
X-GitHub-Login: peperunas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/gnu-efi/default.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/development/libraries/gnu-efi/default.nix b/pkgs/development/libraries/gnu-efi/default.nix
index d95a00b6ee6b..70ab310fba91 100644
--- a/pkgs/development/libraries/gnu-efi/default.nix
+++ b/pkgs/development/libraries/gnu-efi/default.nix
@@ -20,6 +20,9 @@ stdenv.mkDerivation rec {
     "PREFIX=\${out}"
     "HOSTCC=${buildPackages.stdenv.cc.targetPrefix}cc"
     "CROSS_COMPILE=${stdenv.cc.targetPrefix}"
+  ] ++ lib.optionals (!stdenv.cc.isGNU) [
+    # Make unconditional next mass rebuild
+    "CC=${stdenv.cc.targetPrefix}cc"
   ];
 
   passthru.updateScript = gitUpdater {
