From: "Luna Nova" <git@lunnova.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] discord: add wayland to library path
Date: Mon, 26 Dec 2022 20:31:28 +0000
Message-ID: <207872.patch.b4a58dc95462@nixpkgs.nixlore.dev>
In-Reply-To: <207872@nixpkgs.nixlore.dev>
References: <207872@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/207872/commits/b4a58dc9546290f78396923c077fe72721a3ab92
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixes https://github.com/NixOS/nixpkgs/issues/207820

(cherry picked from commit fbe0bfd1e26bcc2cbadbb2bb9ffc3f3067bfc6b2)
---
 .../networking/instant-messengers/discord/linux.nix             | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/applications/networking/instant-messengers/discord/linux.nix b/pkgs/applications/networking/instant-messengers/discord/linux.nix
index 0b246125ffe7..c7d33b4e8d2e 100644
--- a/pkgs/applications/networking/instant-messengers/discord/linux.nix
+++ b/pkgs/applications/networking/instant-messengers/discord/linux.nix
@@ -5,6 +5,7 @@
 , libXScrnSaver, libXcomposite, libXcursor, libXdamage, libXext, libXfixes
 , libXi, libXrandr, libXrender, libXtst, libxcb, libxshmfence, mesa, nspr, nss
 , pango, systemd, libappindicator-gtk3, libdbusmenu, writeScript, python3, runCommand
+, wayland
 , branch
 , common-updater-scripts, withOpenASAR ? false }:
 
@@ -82,6 +83,7 @@ stdenv.mkDerivation rec {
     libXScrnSaver
     libappindicator-gtk3
     libdbusmenu
+    wayland
   ];
 
   installPhase = ''
