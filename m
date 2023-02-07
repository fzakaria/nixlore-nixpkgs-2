From: "Jake Waksbaum" <jake.waksbaum@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 08/14] Add comment about checkSCCSversion
Date: Tue, 07 Feb 2023 17:08:17 +0000
Message-ID: <215158.patch.725d249bb0ad@nixpkgs.nixlore.dev>
In-Reply-To: <215158@nixpkgs.nixlore.dev>
References: <215158@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/215158/commits/725d249bb0ad458e58bae3ca17cc756878c65aad
X-GitHub-Login: jbaum98
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/compilers/opensmalltalk-vm/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/compilers/opensmalltalk-vm/default.nix b/pkgs/development/compilers/opensmalltalk-vm/default.nix
index 68cef1a063ea..870f44883982 100644
--- a/pkgs/development/compilers/opensmalltalk-vm/default.nix
+++ b/pkgs/development/compilers/opensmalltalk-vm/default.nix
@@ -77,6 +77,7 @@ let
 
       preConfigure = ''
         cd building/${platformDir}/${vmName}/build
+        # Exits with non-zero code if the check fails, counterintuitively
         ../../../../scripts/checkSCCSversion && exit 1
         cp ../plugins.int ../plugins.ext .
         configureFlagsArray=${configureFlagsArray}
