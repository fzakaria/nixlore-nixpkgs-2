From: "Adam Joseph" <adam@westernsemico.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 02/14] Revert "linuxManualConfig: restore functionality of isModular and buildDTBs"
Date: Tue, 25 Jul 2023 21:54:57 +0000
Message-ID: <245449.patch.17d25bf76213@nixpkgs.nixlore.dev>
In-Reply-To: <245449@nixpkgs.nixlore.dev>
References: <245449@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/245449/commits/17d25bf7621334f0534b59422903984183223585
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This reverts commit 284d76ee3ddfde84bcc491f45d7e322da02bbae6.
---
 pkgs/os-specific/linux/kernel/manual-config.nix | 5 +----
 1 file changed, 1 insertion(+), 4 deletions(-)

diff --git a/pkgs/os-specific/linux/kernel/manual-config.nix b/pkgs/os-specific/linux/kernel/manual-config.nix
index 60175f805a68..677cc9363da4 100644
--- a/pkgs/os-specific/linux/kernel/manual-config.nix
+++ b/pkgs/os-specific/linux/kernel/manual-config.nix
@@ -232,10 +232,7 @@ stdenv.mkDerivation ({
     # replicated here to apply to older versions.
     # Makes __FILE__ relative to the build directory.
     "KCPPFLAGS=-fmacro-prefix-map=$(sourceRoot)/="
-    kernelConf.target
-  ] ++ optional isModular "modules"
-    ++ optional buildDTBs "dtbs"
-    ++ extraMakeFlags;
+  ] ++ extraMakeFlags;
 
   installFlags = [
     "INSTALL_PATH=$(out)"
