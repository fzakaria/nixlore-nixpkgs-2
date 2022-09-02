From: "Ryan Lahfa" <masterancpp@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ovmfvartool: use pname rather than name
Date: Fri, 02 Sep 2022 12:20:09 +0000
Message-ID: <189450.patch.c89c3a5b05bf@nixpkgs.nixlore.dev>
In-Reply-To: <189450@nixpkgs.nixlore.dev>
References: <189450@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/189450/commits/c89c3a5b05bf5939d4cae54f1e54bbec015bc783
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This fixes the metadata of the ovmfvartool to include version in name.
---
 pkgs/applications/virtualization/ovmfvartool/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/virtualization/ovmfvartool/default.nix b/pkgs/applications/virtualization/ovmfvartool/default.nix
index dc140254ca2a..1367087e0832 100644
--- a/pkgs/applications/virtualization/ovmfvartool/default.nix
+++ b/pkgs/applications/virtualization/ovmfvartool/default.nix
@@ -1,12 +1,12 @@
 { lib, stdenvNoCC, fetchFromGitHub, python3 }:
 
 stdenvNoCC.mkDerivation rec {
-  name = "ovmfvartool";
+  pname = "ovmfvartool";
   version = "unstable-2021-06-16";
 
   src = fetchFromGitHub {
     owner = "hlandau";
-    repo = name;
+    repo = pname;
     rev = "c4c0c24dce1d201f95dfd69fd7fd9d51ea301377";
     hash = "sha256-3OvYAB41apPn1c2YTKBIEITmHSUMQ0oEijY5DhZWWGo=";
   };
