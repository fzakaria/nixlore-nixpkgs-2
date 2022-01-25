From: "Bobby Rong" <rjl931189261@126.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/9] pantheon.elementary-session-settings: fix xsession TryExec
Date: Tue, 25 Jan 2022 15:14:44 +0000
Message-ID: <156723.patch.69bedc5b9d48@nixpkgs.nixlore.dev>
In-Reply-To: <156723@nixpkgs.nixlore.dev>
References: <156723@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/156723/commits/69bedc5b9d48a874caa62a9debc440731f896081
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Otherwise Pantheon may not appear in display managers.

(cherry picked from commit 45ec3d3d4abdfa98be7b02afd0f1c5b870b6d775)
---
 .../pantheon/desktop/elementary-session-settings/default.nix    | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/desktops/pantheon/desktop/elementary-session-settings/default.nix b/pkgs/desktops/pantheon/desktop/elementary-session-settings/default.nix
index 2c0d2ae100c7..7b87edd61500 100644
--- a/pkgs/desktops/pantheon/desktop/elementary-session-settings/default.nix
+++ b/pkgs/desktops/pantheon/desktop/elementary-session-settings/default.nix
@@ -80,7 +80,7 @@ let
     Name=Pantheon
     Comment=This session provides elementary experience
     Exec=@out@/libexec/pantheon
-    TryExec=${wingpanel}/bin/wingpanel
+    TryExec=${wingpanel}/bin/io.elementary.wingpanel
     Icon=
     DesktopNames=Pantheon
     Type=Application
