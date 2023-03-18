From: "Raito Bezarius" <masterancpp@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/6] python3Packages.guestfs: platforms are the ones libguestfs supports
Date: Sat, 18 Mar 2023 15:13:59 +0000
Message-ID: <221861.patch.0cde352ef1e6@nixpkgs.nixlore.dev>
In-Reply-To: <221861@nixpkgs.nixlore.dev>
References: <221861@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/221861/commits/0cde352ef1e6442a825a8e7a0c1d266349bb3d5d
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This ensures the proper propagation for `lib.meta.availableOn` to work fine.
---
 pkgs/development/python-modules/guestfs/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/python-modules/guestfs/default.nix b/pkgs/development/python-modules/guestfs/default.nix
index 0f1d2ddf05cc..68401e9ea4d9 100644
--- a/pkgs/development/python-modules/guestfs/default.nix
+++ b/pkgs/development/python-modules/guestfs/default.nix
@@ -20,5 +20,6 @@ buildPythonPackage rec {
     description = "Use libguestfs from Python";
     license = licenses.lgpl2Plus;
     maintainers = with maintainers; [ grahamc ];
+    inherit (libguestfs.meta) platforms;
   };
 }
