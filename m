From: "Tobias Mayer" <tobim@fastmail.fm>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] re2: fix for pkgsStatic
Date: Sat, 23 Jan 2021 11:55:18 +0000
Message-ID: <110581.patch.d8f5767d7c8e@nixpkgs.nixlore.dev>
In-Reply-To: <110581@nixpkgs.nixlore.dev>
References: <110581@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/110581/commits/d8f5767d7c8e9e9845774d0cad21428033a7d544
X-GitHub-Login: tobim
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/re2/default.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/development/libraries/re2/default.nix b/pkgs/development/libraries/re2/default.nix
index faa576faa0d0..c298058d5a02 100644
--- a/pkgs/development/libraries/re2/default.nix
+++ b/pkgs/development/libraries/re2/default.nix
@@ -17,10 +17,14 @@ stdenv.mkDerivation {
     substituteInPlace Makefile  --replace "SED_INPLACE=sed -i '''" "SED_INPLACE=sed -i"
   '';
 
+  buildFlags = if stdenv.hostPlatform.isStatic then [ "static" ] else null;
+
   preCheck = "patchShebangs runtests";
   doCheck = true;
   checkTarget = "test";
 
+  installTargets = if stdenv.hostPlatform.isStatic then [ "static-install" ] else null;
+
   doInstallCheck = true;
   installCheckTarget = "testinstall";
 
