From: "Ricardo M. Correia" <rcorreia@wizy.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] keepassxc: build in release mode instead of debug mode
Date: Thu, 03 Jun 2021 14:18:23 +0000
Message-ID: <125505.patch.23f7568839df@nixpkgs.nixlore.dev>
In-Reply-To: <125505@nixpkgs.nixlore.dev>
References: <125505@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/125505/commits/23f7568839df2571934c8229ed8d0ea7248d3ca0
X-GitHub-Login: wizeman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This solves a build failure caused by the warnings mentioned in
keepassxreboot/keepassxc#1932.
---
 pkgs/applications/misc/keepassx/community.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/applications/misc/keepassx/community.nix b/pkgs/applications/misc/keepassx/community.nix
index fe09345349e5..b30bca57c14c 100644
--- a/pkgs/applications/misc/keepassx/community.nix
+++ b/pkgs/applications/misc/keepassx/community.nix
@@ -65,6 +65,7 @@ stdenv.mkDerivation rec {
   ];
 
   cmakeFlags = [
+    "-DCMAKE_BUILD_TYPE=Release"
     "-DKEEPASSXC_BUILD_TYPE=Release"
     "-DWITH_GUI_TESTS=ON"
     "-DWITH_XC_AUTOTYPE=ON"
