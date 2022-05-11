From: "Yu-Chen Ding" <8792460+res0Nanz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] wolfram-engine: fix quotes in installation script
Date: Wed, 11 May 2022 17:48:31 +0000
Message-ID: <172588.patch.e98f71d47777@nixpkgs.nixlore.dev>
In-Reply-To: <172588@nixpkgs.nixlore.dev>
References: <172588@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/172588/commits/e98f71d47777d1f49d8d7f2d218cac6761cffd32
X-GitHub-Login: res0Nanz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/science/math/wolfram-engine/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/science/math/wolfram-engine/default.nix b/pkgs/applications/science/math/wolfram-engine/default.nix
index 8b531b2c885a..cf9364ffac17 100644
--- a/pkgs/applications/science/math/wolfram-engine/default.nix
+++ b/pkgs/applications/science/math/wolfram-engine/default.nix
@@ -101,7 +101,7 @@ stdenv.mkDerivation rec {
     # Fix the installation script
     patchShebangs MathInstaller
     substituteInPlace MathInstaller \
-      --replace "`hostname`" "" \
+      --replace '`hostname`' "" \
       --replace "chgrp" "# chgrp" \
       --replace "chown" ": # chown"
 
