From: "Steven Sherry" <steven.sherry@affinityforapps.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pinentry: remove qt for darwin due to build issues with qt
Date: Sat, 01 Jan 2022 22:18:14 +0000
Message-ID: <153113.patch.2dbca5d4b9aa@nixpkgs.nixlore.dev>
In-Reply-To: <153113@nixpkgs.nixlore.dev>
References: <153113@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/153113/commits/2dbca5d4b9aa012e48fb5aa39a656db2e7faf048
X-GitHub-Login: Steven0351
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/security/pinentry/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/tools/security/pinentry/default.nix b/pkgs/tools/security/pinentry/default.nix
index f34acafc9fe9..2de900483f09 100644
--- a/pkgs/tools/security/pinentry/default.nix
+++ b/pkgs/tools/security/pinentry/default.nix
@@ -3,7 +3,7 @@
 , ncurses, gtk2, gcr, libcap, libsecret
 , enabledFlavors ? [ "curses" "tty" "gtk2" "emacs" ]
   ++ lib.optionals stdenv.isLinux [ "gnome3" ]
-  ++ lib.optionals (stdenv.hostPlatform.system != "aarch64-darwin") [ "qt" ]
+  ++ lib.optionals (!stdenv.isDarwin) [ "qt" ]
 }:
 
 with lib;
