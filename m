From: "Brian Leung" <leungbk@posteo.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] emacs: Enable SQLite3 and WebP for Emacs >=29
Date: Wed, 31 May 2023 00:12:49 +0000
Message-ID: <235092.patch.0bf7571e2f7c@nixpkgs.nixlore.dev>
In-Reply-To: <235092@nixpkgs.nixlore.dev>
References: <235092@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/235092/commits/0bf7571e2f7c063f0cf605cf137440c503d28975
X-GitHub-Login: leungbk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/editors/emacs/generic.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/editors/emacs/generic.nix b/pkgs/applications/editors/emacs/generic.nix
index b42d5e8a1ae6..ddfdbe337186 100644
--- a/pkgs/applications/editors/emacs/generic.nix
+++ b/pkgs/applications/editors/emacs/generic.nix
@@ -89,11 +89,11 @@
 , withMotif ? false
 , withNS ? stdenv.isDarwin && !(variant == "macport" || noGui)
 , withPgtk ? false
-, withSQLite3 ? false
+, withSQLite3 ? lib.versionAtLeast version "29"
 , withSystemd ? lib.meta.availableOn stdenv.hostPlatform systemd
 , withToolkitScrollBars ? true
 , withTreeSitter ? lib.versionAtLeast version "29"
-, withWebP ? false
+, withWebP ? lib.versionAtLeast version "29"
 , withX ? !(stdenv.isDarwin || noGui || withPgtk)
 , withXinput2 ? withX && lib.versionAtLeast version "29"
 , withXwidgets ? false
