From: "Bobby Rong" <rjl931189261@126.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] elementary-planner: pick up hardcoded icon theme
Date: Thu, 17 Mar 2022 08:40:58 +0000
Message-ID: <164555.patch.76ab64ad6c10@nixpkgs.nixlore.dev>
In-Reply-To: <164555@nixpkgs.nixlore.dev>
References: <164555@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/164555/commits/76ab64ad6c10b2bab9934f66a841e7db9b8bf3f7
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

With https://github.com/NixOS/nixpkgs/pull/163623, we need to handle
the hardcoded icon theme ourselves.

Co-authored-by: Jan Tojnar <jtojnar@gmail.com>
---
 pkgs/applications/office/elementary-planner/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/applications/office/elementary-planner/default.nix b/pkgs/applications/office/elementary-planner/default.nix
index 3cc94e2ff343..2cb3efd8f308 100644
--- a/pkgs/applications/office/elementary-planner/default.nix
+++ b/pkgs/applications/office/elementary-planner/default.nix
@@ -78,6 +78,8 @@ stdenv.mkDerivation rec {
     gappsWrapperArgs+=(
       # The GTK theme is hardcoded.
       --prefix XDG_DATA_DIRS : "${pantheon.elementary-gtk-theme}/share"
+      # The icon theme is hardcoded.
+      --prefix XDG_DATA_DIRS : "$XDG_ICON_DIRS"
     )
   '';
 
