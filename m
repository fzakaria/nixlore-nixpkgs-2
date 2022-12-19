From: "Yurii Matsiuk" <24990891+ymatsiuk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] slack: add wayland dependency
Date: Mon, 19 Dec 2022 13:35:40 +0000
Message-ID: <206858.patch.66c2a1333217@nixpkgs.nixlore.dev>
In-Reply-To: <206858@nixpkgs.nixlore.dev>
References: <206858@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/206858/commits/66c2a1333217cd039f756f890a70f15af2dabb7b
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixes startup error:
[6173:1219/081615.058096:ERROR:wayland_connection.cc(157)] Failed to load libwayland-cursor.so.0.
[6173:1219/081615.058130:ERROR:ozone_platform_wayland.cc(220)] Failed to initialize Wayland platform
[6173:1219/081615.058146:ERROR:env.cc(255)] The platform failed to initialize.  Exiting.

(cherry picked from commit 3eda3c20117af54ab65f2ea6f1408aa672769591)
---
 .../networking/instant-messengers/slack/default.nix             | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/applications/networking/instant-messengers/slack/default.nix b/pkgs/applications/networking/instant-messengers/slack/default.nix
index 325d5330d62e..1f0d00e63785 100644
--- a/pkgs/applications/networking/instant-messengers/slack/default.nix
+++ b/pkgs/applications/networking/instant-messengers/slack/default.nix
@@ -34,6 +34,7 @@
 , pango
 , pipewire
 , systemd
+, wayland
 , xdg-utils
 , xorg
 }:
@@ -121,6 +122,7 @@ let
       pipewire
       stdenv.cc.cc
       systemd
+      wayland
       xorg.libX11
       xorg.libXScrnSaver
       xorg.libXcomposite
