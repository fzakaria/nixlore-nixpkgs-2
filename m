From: =?utf-8?q?J=C3=B6rg_Thalheim?= <joerg@thalheim.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3.pkgs.ldaptor: disable checks, remove broken
Date: Wed, 11 May 2022 12:52:43 +0000
Message-ID: <172566.patch.96a514a232c8@nixpkgs.nixlore.dev>
In-Reply-To: <172566@nixpkgs.nixlore.dev>
References: <172566@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/172566/commits/96a514a232c866ffc044c88214390ee30bd6804b
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/ldaptor/default.nix | 7 +++++--
 1 file changed, 5 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/ldaptor/default.nix b/pkgs/development/python-modules/ldaptor/default.nix
index 1f6975ff2559..55725fb49c9f 100644
--- a/pkgs/development/python-modules/ldaptor/default.nix
+++ b/pkgs/development/python-modules/ldaptor/default.nix
@@ -33,6 +33,11 @@ buildPythonPackage rec {
     twisted
   ];
 
+  # Test creates an excessive amount of temporary files (order of millions).
+  # Cleaning up those files already took over 15 hours already on my zfs
+  # filesystem and is not finished yet.
+  doCheck = false;
+
   checkPhase = ''
     trial -j$NIX_BUILD_CORES ldaptor
   '';
@@ -42,7 +47,5 @@ buildPythonPackage rec {
     homepage = "https://github.com/twisted/ldaptor";
     license = licenses.mit;
     maintainers = with maintainers; [ SuperSandro2000 ];
-    # tests hang or fail with "no space left on device"
-    broken = true;
   };
 }
