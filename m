From: "AndersonTorres" <torres.anderson.85@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pythonPackages.hid: generalize postPatch
Date: Thu, 24 Jun 2021 20:38:03 +0000
Message-ID: <128039.patch.ba4f15538d5d@nixpkgs.nixlore.dev>
In-Reply-To: <128039@nixpkgs.nixlore.dev>
References: <128039@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/128039/commits/ba4f15538d5d57fbf3d60f5d678e169450d2d8ac
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

According to @afontaine, the custom patch works in a Macintosh. Therefore I will
drop the conditional.
---
 pkgs/development/python-modules/hid/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/hid/default.nix b/pkgs/development/python-modules/hid/default.nix
index c45cf3d9a65e..8dc134c61c0f 100644
--- a/pkgs/development/python-modules/hid/default.nix
+++ b/pkgs/development/python-modules/hid/default.nix
@@ -19,7 +19,7 @@ buildPythonPackage rec {
 
   checkInputs = [ nose ];
 
- postPatch = lib.optionalString stdenv.isLinux ''
+ postPatch = ''
     hidapi=${hidapi}/lib/
     test -d $hidapi || { echo "ERROR: $hidapi doesn't exist, please update/fix this build expression."; exit 1; }
     sed -i -e "s|libhidapi|$hidapi/libhidapi|" hid/__init__.py
