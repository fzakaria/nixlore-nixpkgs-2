From: "Guillaume Girol" <symphorien+git@xlumurb.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] caffeine-ng: fix icon
Date: Sat, 23 Apr 2022 17:01:04 +0000
Message-ID: <169974.patch.8718363e3407@nixpkgs.nixlore.dev>
In-Reply-To: <169974@nixpkgs.nixlore.dev>
References: <169974@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/169974/commits/8718363e34073a868dcdf8a7941e134818d8d1b9
X-GitHub-Login: symphorien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/X11/caffeine-ng/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/tools/X11/caffeine-ng/default.nix b/pkgs/tools/X11/caffeine-ng/default.nix
index 36d43ea75d4d..3df6828f8ca7 100644
--- a/pkgs/tools/X11/caffeine-ng/default.nix
+++ b/pkgs/tools/X11/caffeine-ng/default.nix
@@ -36,6 +36,7 @@ python3Packages.buildPythonApplication rec {
     cp -r share $out/
     # autostart file
     cp -r $out/lib/python*/site-packages/etc $out/etc/
+    mv $out/lib/python*/site-packages/caffeine/assets/icons $out/share
     glib-compile-schemas --strict $out/share/glib-2.0/schemas
     for i in $(find $out -name "*.desktop"); do
       substituteInPlace $i --replace /usr $out
