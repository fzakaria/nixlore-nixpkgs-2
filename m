From: "Alexander Kiselyov" <aleksandr.kiselyov@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python3Packages.pydmd: marked as broken at aarch64
Date: Sat, 21 Aug 2021 10:08:26 +0000
Message-ID: <135055.patch.02753974e0a5@nixpkgs.nixlore.dev>
In-Reply-To: <135055@nixpkgs.nixlore.dev>
References: <135055@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/135055/commits/02753974e0a57021355189dc1db03916a91003c3
X-GitHub-Login: yl3dy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/pydmd/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/development/python-modules/pydmd/default.nix b/pkgs/development/python-modules/pydmd/default.nix
index 56e735ffcdd3..32f0dde17af8 100644
--- a/pkgs/development/python-modules/pydmd/default.nix
+++ b/pkgs/development/python-modules/pydmd/default.nix
@@ -1,4 +1,5 @@
 { lib
+, stdenv
 , python
 , fetchFromGitHub
 , buildPythonPackage
@@ -33,5 +34,6 @@ buildPythonPackage rec {
     homepage = "https://mathlab.github.io/PyDMD/";
     license = lib.licenses.mit;
     maintainers = with lib.maintainers; [ yl3dy ];
+    broken = stdenv.hostPlatform.isAarch64;
   };
 }
