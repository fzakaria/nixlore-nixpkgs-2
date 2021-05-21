From: "Mario Rodas" <marsam@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] alacritty: fix build on darwin
Date: Fri, 21 May 2021 11:26:16 +0000
Message-ID: <123892.patch.06a355fe2cd6@nixpkgs.nixlore.dev>
In-Reply-To: <123892@nixpkgs.nixlore.dev>
References: <123892@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/123892/commits/06a355fe2cd63eaf57717b53f60acd7d77c8cf78
X-GitHub-Login: marsam
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/terminal-emulators/alacritty/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/applications/terminal-emulators/alacritty/default.nix b/pkgs/applications/terminal-emulators/alacritty/default.nix
index 62a338909f2c..6f9631140fcc 100644
--- a/pkgs/applications/terminal-emulators/alacritty/default.nix
+++ b/pkgs/applications/terminal-emulators/alacritty/default.nix
@@ -24,6 +24,7 @@
 , libxkbcommon
 , wayland
 , xdg-utils
+, libiconv
 
   # Darwin Frameworks
 , AppKit
@@ -81,6 +82,7 @@ rustPlatform.buildRustPackage rec {
     CoreText
     Foundation
     OpenGL
+    libiconv
   ];
 
   outputs = [ "out" "terminfo" ];
