From: "Maximilian Bosch" <maximilian@mbosch.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] clipman: 1.6.1 -> 1.6.2, re-add myself as maintainer, install man-pages
Date: Sat, 29 Apr 2023 16:09:21 +0000
Message-ID: <228945.patch.79dbb06c2522@nixpkgs.nixlore.dev>
In-Reply-To: <228945@nixpkgs.nixlore.dev>
References: <228945@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/228945/commits/79dbb06c25224e8d0da1bd9a4c361a3412035932
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

ChangeLog: https://github.com/yory8/clipman/releases/tag/v1.6.2

While it's not the ideal tool, it's the closest one to what I want to
have (clipboard contents being retained after closing a terminal on sway),
so I guess I'll have to stick to it for now. And since I already
packaged it, I decided to just become a maintainer again.

There are no functional changes in this release, however the man-page
got improved. Adapted the package to also install it.

(cherry picked from commit 5a1e93e67ff04bf71d1c215295c8383c93f607c1)
---
 pkgs/tools/wayland/clipman/default.nix | 12 ++++++++----
 1 file changed, 8 insertions(+), 4 deletions(-)

diff --git a/pkgs/tools/wayland/clipman/default.nix b/pkgs/tools/wayland/clipman/default.nix
index d91699ba7295..1382e7d0838d 100644
--- a/pkgs/tools/wayland/clipman/default.nix
+++ b/pkgs/tools/wayland/clipman/default.nix
@@ -3,35 +3,39 @@
 , lib
 , wl-clipboard
 , makeWrapper
+, installShellFiles
 }:
 
 buildGoModule rec {
   pname = "clipman";
-  version = "1.6.1";
+  version = "1.6.2";
 
   src = fetchFromGitHub {
     owner = "yory8";
     repo = pname;
     rev = "v${version}";
-    sha256 = "sha256-aZvtgeaS3xxl5/A/Pwlbu0sI7bw2MONbEIK42IDcMy0=";
+    sha256 = "sha256-lahya0w1bgcTnpxANxNT2MIWu5yVUdqQl19kQzwUdAw=";
   };
 
   vendorSha256 = "sha256-Z/sVCJz/igPDdeczC6pemLub6X6z4ZGlBwBmRsEnXKI=";
 
+  outputs = [ "out" "man" ];
+
   doCheck = false;
 
-  nativeBuildInputs = [ makeWrapper ];
+  nativeBuildInputs = [ makeWrapper installShellFiles ];
 
   postInstall = ''
     wrapProgram $out/bin/clipman \
       --prefix PATH : ${lib.makeBinPath [ wl-clipboard ]}
+    installManPage docs/*.1
   '';
 
   meta = with lib; {
     homepage = "https://github.com/yory8/clipman";
     description = "A simple clipboard manager for Wayland";
     license = licenses.gpl3Only;
-    maintainers = with maintainers; [ ];
+    maintainers = with maintainers; [ ma27 ];
     platforms = platforms.linux;
   };
 }
