From: "Emily Trau" <emily@downunderctf.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] darwin.xcode.fetch-xcode: fix filename collision
Date: Fri, 28 Jul 2023 04:15:55 +0000
Message-ID: <245826.patch.12e6229b0116@nixpkgs.nixlore.dev>
In-Reply-To: <245826@nixpkgs.nixlore.dev>
References: <245826@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/245826/commits/12e6229b01164b1077dca7dea2297c561a94c802
X-GitHub-Login: emilytrau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/os-specific/darwin/xcode/default.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/os-specific/darwin/xcode/default.nix b/pkgs/os-specific/darwin/xcode/default.nix
index 72d69dfb1fb5..b38f071c4aa8 100644
--- a/pkgs/os-specific/darwin/xcode/default.nix
+++ b/pkgs/os-specific/darwin/xcode/default.nix
@@ -43,7 +43,8 @@ let requireXcode = version: sha256:
       fi
 
       echo "Importing $xc into the nix store..."
-      mv $xc $tmp/Xcode-${version}.app
+      mv $xc $tmp/_Xcode.app
+      mv $tmp/_Xcode.app $tmp/Xcode-${version}.app
       finalPath=$(nix-store --add-fixed --recursive sha256 "$tmp/Xcode-${version}.app")
 
       echo "Done! Xcode.app is at $finalPath"
