From: "Woze Parrot" <wozeparrot@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] hyprland: fix comment
Date: Sat, 23 Apr 2022 15:08:23 +0000
Message-ID: <169960.patch.b91a92049609@nixpkgs.nixlore.dev>
In-Reply-To: <169960@nixpkgs.nixlore.dev>
References: <169960@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/169960/commits/b91a92049609f7bccd5c5129e88c5aca5f163b3f
X-GitHub-Login: wozeparrot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/window-managers/hyprland/default.nix | 6 ++----
 1 file changed, 2 insertions(+), 4 deletions(-)

diff --git a/pkgs/applications/window-managers/hyprland/default.nix b/pkgs/applications/window-managers/hyprland/default.nix
index cd186575561c..cdf9aec1ec95 100644
--- a/pkgs/applications/window-managers/hyprland/default.nix
+++ b/pkgs/applications/window-managers/hyprland/default.nix
@@ -47,12 +47,10 @@ stdenv.mkDerivation rec {
     xcbutilwm
   ];
 
-  # patch includes to build using nix supplied header files instead of the submodule header files
-  prePatch = ''
+  # build with system wlroots
+  postPatch = ''
     sed -Ei 's/"\.\.\/wlroots\/include\/([a-zA-Z0-9./_-]+)"/<\1>/g' src/includes.hpp
-  '';
 
-  postPatch = ''
     make protocols
   '';
 
