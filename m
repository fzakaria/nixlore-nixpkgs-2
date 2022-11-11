From: "Shamrock Lee" <44064051+ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] xrootd: mark broken as the library / binary doesn't work
Date: Fri, 11 Nov 2022 20:00:11 +0000
Message-ID: <200748.patch.ca13bf79c476@nixpkgs.nixlore.dev>
In-Reply-To: <200748@nixpkgs.nixlore.dev>
References: <200748@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/200748/commits/ca13bf79c4767e4fa8a5f9a778fbe797b9389359
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/networking/xrootd/default.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/tools/networking/xrootd/default.nix b/pkgs/tools/networking/xrootd/default.nix
index 454ee0944620..754883110c43 100644
--- a/pkgs/tools/networking/xrootd/default.nix
+++ b/pkgs/tools/networking/xrootd/default.nix
@@ -104,5 +104,9 @@ stdenv.mkDerivation rec {
     license = licenses.lgpl3Plus;
     platforms = platforms.all;
     maintainers = with maintainers; [ ShamrockLee ];
+    # The libraries and the binary doesn't work
+    # xrdcp "Could not load authentication handler", libXrdSec-5.so isn't found
+    # See #169677
+    broken = true;
   };
 }
