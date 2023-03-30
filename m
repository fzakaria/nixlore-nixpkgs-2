From: "Morgan Helton" <mhelton@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gutenprint: add perl to nativeBuildInputs
Date: Thu, 30 Mar 2023 22:54:45 +0000
Message-ID: <223978.patch.15422244fb9f@nixpkgs.nixlore.dev>
In-Reply-To: <223978@nixpkgs.nixlore.dev>
References: <223978@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/223978/commits/15422244fb9f3c088379f773e8d5f4cbea87ab52
X-GitHub-Login: devusb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/misc/drivers/gutenprint/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/misc/drivers/gutenprint/default.nix b/pkgs/misc/drivers/gutenprint/default.nix
index 7cdf66377d8f..8004af7686e1 100644
--- a/pkgs/misc/drivers/gutenprint/default.nix
+++ b/pkgs/misc/drivers/gutenprint/default.nix
@@ -16,7 +16,7 @@ stdenv.mkDerivation rec {
 
   strictDeps = true;
   nativeBuildInputs = [ makeWrapper pkg-config ]
-    ++ lib.optional cupsSupport cups; # for cups-config
+    ++ lib.optionals cupsSupport [ cups perl ]; # for cups-config
   buildInputs =
     [ ijs zlib ]
     ++ lib.optionals gimp2Support [ gimp.gtk gimp ]
