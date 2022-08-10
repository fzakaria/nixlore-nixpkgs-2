From: "LoveIsGrief" <LoveIsGrief@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] x11: Source .profile and .xprofile
Date: Wed, 10 Aug 2022 20:50:23 +0000
Message-ID: <185987.patch.881512e23f51@nixpkgs.nixlore.dev>
In-Reply-To: <185987@nixpkgs.nixlore.dev>
References: <185987@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/185987/commits/881512e23f51f0c00f5adb58788998aca65ebea3
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Other popular distros (OpenSuse, Ubuntu, Gentoo, Arch) read $HOME/.profile when starting X11 display managers.
When moving to nixOS, that is then broken leading to unpredictable behavior (probably programs not working).

This adds similar behavior to https://github.com/sddm/sddm/blob/develop/data/scripts/Xsession

Related to #185979
---
 nixos/modules/services/x11/display-managers/default.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/nixos/modules/services/x11/display-managers/default.nix b/nixos/modules/services/x11/display-managers/default.nix
index cc94fe7c0bef..03bf5d1cd2da 100644
--- a/nixos/modules/services/x11/display-managers/default.nix
+++ b/nixos/modules/services/x11/display-managers/default.nix
@@ -35,6 +35,10 @@ let
       # Shared environment setup for graphical sessions.
 
       . /etc/profile
+      if test -f ~/.profile; then
+          source ~/.profile
+      fi
+
       cd "$HOME"
 
       # Allow the user to execute commands at the beginning of the X session.
