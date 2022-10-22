From: "Jan Tojnar" <jtojnar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 13/18] gnome.updateScript: Prevent downgrading packages
Date: Sat, 22 Oct 2022 15:26:23 +0000
Message-ID: <197238.patch.812dd30e629d@nixpkgs.nixlore.dev>
In-Reply-To: <197238@nixpkgs.nixlore.dev>
References: <197238@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/197238/commits/812dd30e629dbc6cf7be240de004ca70799cce87
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/desktops/gnome/update.nix | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/pkgs/desktops/gnome/update.nix b/pkgs/desktops/gnome/update.nix
index 9f03be660ae5..ce8ed07a5ae3 100644
--- a/pkgs/desktops/gnome/update.nix
+++ b/pkgs/desktops/gnome/update.nix
@@ -25,6 +25,7 @@ let
     import os
     import subprocess
     import sys
+    from libversion import Version
 
     _, attr_path, package_name, package_version, version_policy, *remaining_args = sys.argv
 
@@ -51,6 +52,12 @@ let
         ],
         encoding="utf-8",
     )
+
+    if Version(latest_tag) <= Version(package_version):
+        # No newer updates found.
+        print(json.dumps([]))
+        sys.exit(0)
+
     latest_tag = latest_tag.strip()
     subprocess.run(
         [
