From: "Felix Singer" <felixsinger@posteo.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] flashrom-stable: Unbreak Darwin
Date: Sun, 14 May 2023 03:29:24 +0000
Message-ID: <231782.patch.54afef0e6bb1@nixpkgs.nixlore.dev>
In-Reply-To: <231782@nixpkgs.nixlore.dev>
References: <231782@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/231782/commits/54afef0e6bb143876d9cc51f1a674ecc2789a772
X-GitHub-Login: felixsinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Felix Singer <felixsinger@posteo.net>
---
 pkgs/tools/misc/flashrom-stable/default.nix | 5 ++---
 1 file changed, 2 insertions(+), 3 deletions(-)

diff --git a/pkgs/tools/misc/flashrom-stable/default.nix b/pkgs/tools/misc/flashrom-stable/default.nix
index 168b355475bc..6853773c507e 100644
--- a/pkgs/tools/misc/flashrom-stable/default.nix
+++ b/pkgs/tools/misc/flashrom-stable/default.nix
@@ -30,8 +30,8 @@ stdenv.mkDerivation rec {
     libgpiod
     libjaylink
     libusb1
-    pciutils
-  ];
+  ]
+  lib.optional (!stdenv.isDarwin) [ pciutils ];
 
   makeFlags = [ "PREFIX=$(out)" "libinstall" ];
 
@@ -41,6 +41,5 @@ stdenv.mkDerivation rec {
     license = with licenses; [ gpl2 gpl2Plus ];
     maintainers = with maintainers; [ felixsinger ];
     platforms = platforms.all;
-    broken = stdenv.isDarwin; # requires DirectHW
   };
 }
