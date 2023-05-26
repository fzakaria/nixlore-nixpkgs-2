From: "Raito Bezarius" <masterancpp@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/6] python3Packages.pyxattr: platforms are the ones xattr supports
Date: Fri, 26 May 2023 12:23:56 +0000
Message-ID: <234218.patch.fbeebc72a56d@nixpkgs.nixlore.dev>
In-Reply-To: <234218@nixpkgs.nixlore.dev>
References: <234218@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/234218/commits/fbeebc72a56da76588beef3fd22d5e8f12904e84
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This ensures the proper propagation for `lib.meta.availableOn` to work.

(cherry picked from commit d99434c90b51c3c1471af47cde35cce5ee6b165d)
---
 pkgs/development/python-modules/pyxattr/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/python-modules/pyxattr/default.nix b/pkgs/development/python-modules/pyxattr/default.nix
index 7e1676dafa63..2bc4a9bf950e 100644
--- a/pkgs/development/python-modules/pyxattr/default.nix
+++ b/pkgs/development/python-modules/pyxattr/default.nix
@@ -21,5 +21,6 @@ buildPythonPackage rec {
     meta = with lib; {
       description = "A Python extension module which gives access to the extended attributes for filesystem objects available in some operating systems";
       license = licenses.lgpl21Plus;
+      inherit (pkgs.attr.meta) platforms;
     };
 }
