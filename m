From: "Tiago Castro" <tiagolobocastro@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] p3x-onenote: switch to stdenvNoCC
Date: Fri, 10 Jun 2022 23:27:51 +0000
Message-ID: <177228.patch.a31f8cb26a59@nixpkgs.nixlore.dev>
In-Reply-To: <177228@nixpkgs.nixlore.dev>
References: <177228@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/177228/commits/a31f8cb26a597d20d86409b57c18efe6a0566c0b
X-GitHub-Login: tiagolobocastro
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Avoids building/downloading as building is not necessary here.

Signed-off-by: Tiago Castro <tiagolobocastro@gmail.com>
---
 pkgs/applications/office/p3x-onenote/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/applications/office/p3x-onenote/default.nix b/pkgs/applications/office/p3x-onenote/default.nix
index 0d5692edfb43..bbca57e752bc 100644
--- a/pkgs/applications/office/p3x-onenote/default.nix
+++ b/pkgs/applications/office/p3x-onenote/default.nix
@@ -1,4 +1,4 @@
-{ lib, stdenv, appimageTools, desktop-file-utils, fetchurl }:
+{ lib, stdenvNoCC, appimageTools, desktop-file-utils, fetchurl }:
 
 let
   version = "2022.4.127";
@@ -8,13 +8,13 @@ let
     aarch64-linux = "-arm64";
     armv7l-linux = "-armv7l";
     x86_64-linux = "";
-  }.${stdenv.hostPlatform.system};
+  }.${stdenvNoCC.hostPlatform.system};
 
   sha256 = {
     aarch64-linux = "09sahxil3lcrr40l1fawglmafl643f5anyi9rlhgi2461yghm4qj";
     armv7l-linux = "14kf455z8705k7ixys4b6rsf1jzsyws6b3gll0bi2ziig0drzzxl";
     x86_64-linux = "05zr0b06qrlg0kbg58l7wn4jn79jcmzxysm6m30qfmkzliyc33sr";
-  }.${stdenv.hostPlatform.system};
+  }.${stdenvNoCC.hostPlatform.system};
 
   src = fetchurl {
     url = "https://github.com/patrikx3/onenote/releases/download/v${version}/P3X-OneNote-${version}${plat}.AppImage";
