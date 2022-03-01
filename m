From: "Federico Beffa" <beffa@fbengineering.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] trilinos: disable auto updates
Date: Tue, 01 Mar 2022 10:07:34 +0000
Message-ID: <162339.patch.7a7a3c62dc59@nixpkgs.nixlore.dev>
In-Reply-To: <162339@nixpkgs.nixlore.dev>
References: <162339@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/162339/commits/7a7a3c62dc5989425a0c8c944539414f99577710
X-GitHub-Login: fedeinthemix
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/science/math/trilinos/default.nix | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/libraries/science/math/trilinos/default.nix b/pkgs/development/libraries/science/math/trilinos/default.nix
index 19d2119622e9..1939b0a5307b 100644
--- a/pkgs/development/libraries/science/math/trilinos/default.nix
+++ b/pkgs/development/libraries/science/math/trilinos/default.nix
@@ -59,7 +59,9 @@ let
 in
 stdenv.mkDerivation rec {
   pname = "trilinos";
-  version = "12.12.1"; # Xyce 7.4 requires version 12.12.1
+  # Xyce 7.4 requires version 12.12.1
+  # nixpkgs-update: no auto update
+  version = "12.12.1";
 
   src = fetchFromGitHub {
     owner = "trilinos";
