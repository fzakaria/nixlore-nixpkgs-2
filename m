From: =?utf-8?q?Alper_=C3=87elik?= <dev.alpercelik@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] magic-enum: fix build issues on gcc 12
Date: Fri, 24 Feb 2023 20:18:19 +0000
Message-ID: <218075.patch.f55af2ad596b@nixpkgs.nixlore.dev>
In-Reply-To: <218075@nixpkgs.nixlore.dev>
References: <218075@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/218075/commits/f55af2ad596b019807f7669239e4444084c268c0
X-GitHub-Login: Alper-Celik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Update pkgs/development/libraries/magic-enum/default.nix

Co-authored-by: Weijia Wang <9713184+wegank@users.noreply.github.com>
---
 pkgs/development/libraries/magic-enum/default.nix | 7 ++++++-
 1 file changed, 6 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/libraries/magic-enum/default.nix b/pkgs/development/libraries/magic-enum/default.nix
index c98143dcc4d6..ccf439ca9190 100644
--- a/pkgs/development/libraries/magic-enum/default.nix
+++ b/pkgs/development/libraries/magic-enum/default.nix
@@ -15,7 +15,12 @@ stdenv.mkDerivation rec{
 
   nativeBuildInputs = [ cmake ];
 
-  doCheck = true;
+  # disable tests until upstream fixes build issues with gcc 12
+  # see https://github.com/Neargye/magic_enum/issues/235
+  doCheck = false;
+  cmakeFlags = [
+    "-DMAGIC_ENUM_OPT_BUILD_TESTS=OFF"
+  ];
 
   meta = with lib;{
     description = "Static reflection for enums (to string, from string, iteration) for modern C++";
