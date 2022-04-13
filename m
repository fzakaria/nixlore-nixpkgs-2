From: "Nazarii Bardiuk" <nazarii@bardiuk.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] caffeine-ng: fix broken tray icon
Date: Wed, 13 Apr 2022 21:30:12 +0000
Message-ID: <168546.patch.a4b6c7c6c487@nixpkgs.nixlore.dev>
In-Reply-To: <168546@nixpkgs.nixlore.dev>
References: <168546@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/168546/commits/a4b6c7c6c487db181f50a3a0feaf1b00db018a56
X-GitHub-Login: nbardiuk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Caffeine adds icons to /usr/share in setup script
https://github.com/caffeine-ng/caffeine-ng/blob/ec85235f6b4acd2cb8986403d072bc7da35d8763/setup.py#L18-L21
---
 pkgs/tools/X11/caffeine-ng/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/tools/X11/caffeine-ng/default.nix b/pkgs/tools/X11/caffeine-ng/default.nix
index 36d43ea75d4d..85f196b460ea 100644
--- a/pkgs/tools/X11/caffeine-ng/default.nix
+++ b/pkgs/tools/X11/caffeine-ng/default.nix
@@ -34,6 +34,7 @@ python3Packages.buildPythonApplication rec {
   postInstall = ''
     mkdir -p $out/share
     cp -r share $out/
+    cp -r caffeine/assets/icons $out/share/icons
     # autostart file
     cp -r $out/lib/python*/site-packages/etc $out/etc/
     glib-compile-schemas --strict $out/share/glib-2.0/schemas
