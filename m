From: "nixdrin" <146267602+nixdrin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] drawio: fix startupWMClass
Date: Sun, 08 Oct 2023 18:10:44 +0000
Message-ID: <259805.patch.d8d5eed67476@nixpkgs.nixlore.dev>
In-Reply-To: <259805@nixpkgs.nixlore.dev>
References: <259805@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/259805/commits/d8d5eed674767343d328db3e1e7d74195d7c1426
X-GitHub-Login: nixdrin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

drawio seems to report "draw.io" as WM_CLASS, not "drawio". Having this
wrong means it does not get associated properly to the desktop entry and
is not grouped properly on the task bar.

(Checked using "xprop WM_CLASS" then clicking the drawio window.)
---
 pkgs/applications/graphics/drawio/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/graphics/drawio/default.nix b/pkgs/applications/graphics/drawio/default.nix
index 2ca3442f704b..92414531522e 100644
--- a/pkgs/applications/graphics/drawio/default.nix
+++ b/pkgs/applications/graphics/drawio/default.nix
@@ -87,7 +87,7 @@ stdenv.mkDerivation rec {
       comment = "draw.io desktop";
       mimeTypes = [ "application/vnd.jgraph.mxfile" "application/vnd.visio" ];
       categories = [ "Graphics" ];
-      startupWMClass = "drawio";
+      startupWMClass = "draw.io";
     })
   ];
 
