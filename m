From: "Jonathan Ringer" <jonringer117@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 096/100] python3Packages.check-manifest: mark broken
Date: Mon, 15 Jun 2020 06:32:20 +0000
Message-ID: <90447.patch.3e9fcf33c6da@nixpkgs.nixlore.dev>
In-Reply-To: <90447@nixpkgs.nixlore.dev>
References: <90447@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/90447/commits/3e9fcf33c6da3d22cd5e1db6f8863b4cc7cf24c4
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

needs pep517 package, which isn't available in nixpkgs
---
 pkgs/development/python-modules/check-manifest/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/python-modules/check-manifest/default.nix b/pkgs/development/python-modules/check-manifest/default.nix
index a4e396780aad..ae5ee106f5c2 100644
--- a/pkgs/development/python-modules/check-manifest/default.nix
+++ b/pkgs/development/python-modules/check-manifest/default.nix
@@ -18,5 +18,6 @@ buildPythonPackage rec {
     description = "Check MANIFEST.in in a Python source package for completeness";
     license = licenses.mit;
     maintainers = with maintainers; [ lewo ];
+    broken = true; # pep517 package doesn't exist in nixpkgs
   };
 }
