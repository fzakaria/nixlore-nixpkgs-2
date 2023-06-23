From: "James Atkins" <code@jamesatkins.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 05/60] utsushi: fix build with SANE 1.1 and above
Date: Fri, 23 Jun 2023 03:15:52 +0000
Message-ID: <239281.patch.a7535e193c4a@nixpkgs.nixlore.dev>
In-Reply-To: <239281@nixpkgs.nixlore.dev>
References: <239281@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/239281/commits/a7535e193c4a32530a739c6170516e96cb59dfd3
X-GitHub-Login: purepani
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Patch utsushi's version checks so it builds with SANE versions 1.1 and
above. It's currently broken on NixOS 23.05.
---
 pkgs/misc/drivers/utsushi/default.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/misc/drivers/utsushi/default.nix b/pkgs/misc/drivers/utsushi/default.nix
index e33a40f0ad5b..e270a21f5d5f 100644
--- a/pkgs/misc/drivers/utsushi/default.nix
+++ b/pkgs/misc/drivers/utsushi/default.nix
@@ -37,6 +37,10 @@ in stdenv.mkDerivation rec {
       url = "https://raw.githubusercontent.com/archlinux/svntogit-community/b3046e0e78b95440f135fcadb19a9eb531729a58/trunk/boost-1.74.patch";
       sha256 = "sha256-W8R1l7ZPcsfiIy1QBJvh0M8du0w1cnTg3PyAz65v4rE=";
     })
+    (fetchpatch {
+      url = "https://gitweb.gentoo.org/repo/gentoo.git/plain/media-gfx/iscan/files/iscan-3.65.0-sane-backends-1.1.patch";
+      sha256 = "sha256-AmMZ+/lrUMR7IU+S8MEn0Ji5pqOiD6izFJBsJ0tCCCw=";
+    })
   ];
 
   nativeBuildInputs = [
