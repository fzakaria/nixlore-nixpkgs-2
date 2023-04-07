From: "Christoph Heiss" <christoph@c8h4.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] fnott: add zlib license to list
Date: Fri, 07 Apr 2023 21:39:32 +0000
Message-ID: <225224.patch.7344ae11ab37@nixpkgs.nixlore.dev>
In-Reply-To: <225224@nixpkgs.nixlore.dev>
References: <225224@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/225224/commits/7344ae11ab37423865c34533d317ebeb2c2feb4d
X-GitHub-Login: christoph-heiss
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

fnott bundles nanosvg in-tree and builds with it, which is licensed
under the zlib license. The `license` meta-attr should reflect this (as
this more or less means nanosvg is part of the project), thus add the
zlib license to it.

See the pull-request discussion [0] and other precedents like [1].

[0] https://github.com/NixOS/nixpkgs/pull/225224
[1] https://bugs.debian.org/cgi-bin/bugreport.cgi?bug=982145#74

Signed-off-by: Christoph Heiss <christoph@c8h4.io>
---
 pkgs/applications/misc/fnott/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/misc/fnott/default.nix b/pkgs/applications/misc/fnott/default.nix
index 5a76ef9028ed..311e532c1267 100644
--- a/pkgs/applications/misc/fnott/default.nix
+++ b/pkgs/applications/misc/fnott/default.nix
@@ -49,7 +49,7 @@ stdenv.mkDerivation rec {
   meta = with lib; {
     homepage = "https://codeberg.org/dnkl/fnott";
     description = "Keyboard driven and lightweight Wayland notification daemon for wlroots-based compositors";
-    license = licenses.mit;
+    license = with licenses; [ mit zlib ];
     maintainers = with maintainers; [ polykernel ];
     platforms = platforms.linux;
   };
