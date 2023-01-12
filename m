From: "K900" <me@0upti.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] roc-toolkit: propagate buildInputs
Date: Thu, 12 Jan 2023 13:23:11 +0000
Message-ID: <210351.patch.91558c86dedf@nixpkgs.nixlore.dev>
In-Reply-To: <210351@nixpkgs.nixlore.dev>
References: <210351@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/210351/commits/91558c86dedf5a84734654f1e4003d7b0fcbd085
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Required by the pkg-config file for libroc.
---
 pkgs/development/libraries/audio/roc-toolkit/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/libraries/audio/roc-toolkit/default.nix b/pkgs/development/libraries/audio/roc-toolkit/default.nix
index e93ff5ef9a77..a4916eecfe41 100644
--- a/pkgs/development/libraries/audio/roc-toolkit/default.nix
+++ b/pkgs/development/libraries/audio/roc-toolkit/default.nix
@@ -33,7 +33,7 @@ stdenv.mkDerivation rec {
     pkg-config
   ];
 
-  buildInputs = [
+  propagatedBuildInputs = [
     libuv
     libunwind
     openfec
