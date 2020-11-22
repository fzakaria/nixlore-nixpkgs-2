From: "Marcelo Garlet Millani" <marcelogmillani@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] thunar: fix build error
Date: Sun, 22 Nov 2020 17:01:10 +0000
Message-ID: <104619.patch.15ae628d94a8@nixpkgs.nixlore.dev>
In-Reply-To: <104619@nixpkgs.nixlore.dev>
References: <104619@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/104619/commits/15ae628d94a8df889d7a3d2b7c5029e0d8b30dc7
X-GitHub-Login: mgmillani
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

$out/lib/systemd/user is a symlink to ${thunar}/lib/systemd/user.
To change the file $out/lib/systemd/user/thunar.service, we need to turn
that link into a folder.
---
 pkgs/desktops/xfce/core/thunar/wrapper.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/desktops/xfce/core/thunar/wrapper.nix b/pkgs/desktops/xfce/core/thunar/wrapper.nix
index cc44e6624571..a7b72b2dd3ec 100644
--- a/pkgs/desktops/xfce/core/thunar/wrapper.nix
+++ b/pkgs/desktops/xfce/core/thunar/wrapper.nix
@@ -14,6 +14,8 @@ symlinkJoin {
     wrapProgram "$out/bin/thunar-settings" \
       --set "THUNARX_MODULE_DIR" "$out/lib/thunarx-3"
 
+    rm -f "$out/lib/systemd/user"
+    mkdir "$out/lib/systemd/user"
     for file in "lib/systemd/user/thunar.service" "share/dbus-1/services/org.xfce.FileManager.service" \
       "share/dbus-1/services/org.xfce.Thunar.FileManager1.service" \
       "share/dbus-1/services/org.xfce.Thunar.service"
