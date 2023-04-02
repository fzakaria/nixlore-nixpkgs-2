From: "Zaedus" <thezaedus@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] citra: fix source file not found error
Date: Sun, 02 Apr 2023 08:26:10 +0000
Message-ID: <224337.patch.84909306d8be@nixpkgs.nixlore.dev>
In-Reply-To: <224337@nixpkgs.nixlore.dev>
References: <224337@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/224337/commits/84909306d8be02663cd568fc93bdb36efdc04aef
X-GitHub-Login: Zaedus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/emulators/citra/generic.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/applications/emulators/citra/generic.nix b/pkgs/applications/emulators/citra/generic.nix
index 95f66294deb5..5a5c3c0ddab1 100644
--- a/pkgs/applications/emulators/citra/generic.nix
+++ b/pkgs/applications/emulators/citra/generic.nix
@@ -65,6 +65,10 @@ stdenv.mkDerivation rec {
     ++ lib.optional enableFdk "-DENABLE_FDK=ON";
 
   postPatch = ''
+    # Fix file not found when looking in var/empty instead of opt
+    mkdir externals/dynarmic/src/dynarmic/ir/var
+    ln -s ../opt externals/dynarmic/src/dynarmic/ir/var/empty
+
     # Prep compatibilitylist
     ln -s ${compat-list} ./dist/compatibility_list/compatibility_list.json
 
