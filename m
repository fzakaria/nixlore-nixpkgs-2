From: "Raito Bezarius" <masterancpp@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/6] python3Packages.pyxattr: platforms are the ones xattr supports
Date: Sat, 18 Mar 2023 15:14:00 +0000
Message-ID: <221861.patch.d99434c90b51@nixpkgs.nixlore.dev>
In-Reply-To: <221861@nixpkgs.nixlore.dev>
References: <221861@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/221861/commits/d99434c90b51c3c1471af47cde35cce5ee6b165d
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This ensures the proper propagation for `lib.meta.availableOn` to work.
---
 pkgs/development/python-modules/pyxattr/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/python-modules/pyxattr/default.nix b/pkgs/development/python-modules/pyxattr/default.nix
index 0fe64d2bf901..ac8a1654c9ef 100644
--- a/pkgs/development/python-modules/pyxattr/default.nix
+++ b/pkgs/development/python-modules/pyxattr/default.nix
@@ -21,5 +21,6 @@ buildPythonPackage rec {
     meta = with lib; {
       description = "A Python extension module which gives access to the extended attributes for filesystem objects available in some operating systems";
       license = licenses.lgpl21Plus;
+      inherit (pkgs.attr.meta) platforms;
     };
 }
