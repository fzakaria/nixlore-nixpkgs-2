From: =?utf-8?q?Kasper_Ga=C5=82kowski?= <k@galkowski.xyz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] cl-gtk4.webkit2: mark as broken
Date: Tue, 20 Jun 2023 17:31:49 +0000
Message-ID: <238790.patch.ec7dea44bf0e@nixpkgs.nixlore.dev>
In-Reply-To: <238790@nixpkgs.nixlore.dev>
References: <238790@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/238790/commits/ec7dea44bf0e6086cd62f0d90ef7d9e0789d7127
X-GitHub-Login: Uthar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Doesn't work with the new webkitgtk_6_0
---
 pkgs/development/lisp-modules/packages.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/development/lisp-modules/packages.nix b/pkgs/development/lisp-modules/packages.nix
index a963daf7f36e..e70500d98639 100644
--- a/pkgs/development/lisp-modules/packages.nix
+++ b/pkgs/development/lisp-modules/packages.nix
@@ -719,6 +719,8 @@ let
     nativeLibs = [
       pkgs.webkitgtk_6_0
     ];
+    # Requires old webkitgtk_5_0 which was replaced by webkitgtk_6_0
+    meta.broken = true;
   };
 
   cl-avro = build-asdf-system {
