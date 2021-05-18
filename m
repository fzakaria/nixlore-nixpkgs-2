From: =?utf-8?q?Andr=C3=A9_Silva?= <andrerfosilva@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] geoclue2: fix getting a location if the computer has no wifi
Date: Tue, 18 May 2021 22:19:49 +0000
Message-ID: <123593.patch.009a8d464267@nixpkgs.nixlore.dev>
In-Reply-To: <123593@nixpkgs.nixlore.dev>
References: <123593@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/123593/commits/009a8d464267f8b1fe52db96ad845f6540843f7c
X-GitHub-Login: andresilva
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/geoclue/default.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/development/libraries/geoclue/default.nix b/pkgs/development/libraries/geoclue/default.nix
index 360094ea7655..f7d923e9f102 100644
--- a/pkgs/development/libraries/geoclue/default.nix
+++ b/pkgs/development/libraries/geoclue/default.nix
@@ -49,6 +49,10 @@ stdenv.mkDerivation rec {
       url = "https://gitlab.freedesktop.org/geoclue/geoclue/commit/1a00809a0d89b0849a57647c878d192354247a33.patch";
       sha256 = "6FuiukgFWg2cEKt8LlKP4E0rfSH/ZQgk6Ip1mGJpNFQ=";
     })
+    (fetchpatch {
+      url = "https://salsa.debian.org/freedesktop-team/geoclue-2.0/-/raw/5350f630b7b30cef43453f67c914509af6073c3e/debian/patches/fix-nowifi-query.patch";
+      sha256 = "0a5d4ld7bbi4gd3n0fn5jr1wwfbspc3p0xvy8ra30qvmnvflhdnv";
+    })
 
     ./add-option-for-installation-sysconfdir.patch
   ];
