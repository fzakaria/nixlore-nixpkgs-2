From: "Raito Bezarius" <masterancpp@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] signal-desktop: fix SQLCipher which re-enable encrypted databases
Date: Thu, 25 Mar 2021 03:41:58 +0000
Message-ID: <117555.patch.003ab57fcec4@nixpkgs.nixlore.dev>
In-Reply-To: <117555@nixpkgs.nixlore.dev>
References: <117555@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/117555/commits/003ab57fcec405433bb6a78e3706c56373ae5a03
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../networking/instant-messengers/signal-desktop/default.nix  | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/pkgs/applications/networking/instant-messengers/signal-desktop/default.nix b/pkgs/applications/networking/instant-messengers/signal-desktop/default.nix
index e821e182cd40..0503da5c60a2 100644
--- a/pkgs/applications/networking/instant-messengers/signal-desktop/default.nix
+++ b/pkgs/applications/networking/instant-messengers/signal-desktop/default.nix
@@ -58,7 +58,9 @@ in stdenv.mkDerivation rec {
     gdk-pixbuf
     glib
     gnome2.GConf
-    gtk3
+    # Tracker3 breaks SQLCipher in signal-desktop, turning encrypted DB into plaintext ones.
+    # See https://github.com/NixOS/nixpkgs/issues/108772#issuecomment-806337688
+    (gtk3.override { trackerSupport = false; })
     libX11
     libXScrnSaver
     libXcomposite
