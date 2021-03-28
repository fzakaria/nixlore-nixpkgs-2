From: "ppenguin" <hieronymusv@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/9] Correction: also check for linux env for nativeBuildInputs optionals
Date: Sun, 28 Mar 2021 14:41:32 +0000
Message-ID: <117889.patch.3fa10bbaed90@nixpkgs.nixlore.dev>
In-Reply-To: <117889@nixpkgs.nixlore.dev>
References: <117889@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/117889/commits/3fa10bbaed9071a8d7695975784a33c02ce918dc
X-GitHub-Login: ppenguin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/audio/strawberry/default.nix | 7 ++++++-
 1 file changed, 6 insertions(+), 1 deletion(-)

diff --git a/pkgs/applications/audio/strawberry/default.nix b/pkgs/applications/audio/strawberry/default.nix
index 11606c605b5f..c91bdf9b79d6 100644
--- a/pkgs/applications/audio/strawberry/default.nix
+++ b/pkgs/applications/audio/strawberry/default.nix
@@ -76,7 +76,12 @@ mkDerivation rec {
   ])
   ++ lib.optional withVlc libvlc;
 
-  nativeBuildInputs = [ cmake ninja pkg-config qttools util-linux ];
+  nativeBuildInputs = [
+    cmake ninja pkg-config qttools
+  ]
+  ++ lib.optionals stdenv.isLinux [
+    util-linux
+  ];
 
   cmakeFlags = [
     "-DUSE_SYSTEM_TAGLIB=ON"
