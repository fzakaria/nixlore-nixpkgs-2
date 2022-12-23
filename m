From: "Florian Klink" <flokli@flokli.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/6] wire-desktop: use hash instead of sha256
Date: Fri, 23 Dec 2022 16:52:51 +0000
Message-ID: <207434.patch.57b7b9a54bb2@nixpkgs.nixlore.dev>
In-Reply-To: <207434@nixpkgs.nixlore.dev>
References: <207434@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/207434/commits/57b7b9a54bb2994dbcc6a26d7e37b43b7c600c70
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

With everything being SRI hashes, we can use `hash` now.

(cherry picked from commit aee59c734ea5d99cd2c7b5b17f137ea35b35d941)
---
 .../networking/instant-messengers/wire-desktop/default.nix  | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/applications/networking/instant-messengers/wire-desktop/default.nix b/pkgs/applications/networking/instant-messengers/wire-desktop/default.nix
index 23cc0ca624b3..c579a0f34567 100644
--- a/pkgs/applications/networking/instant-messengers/wire-desktop/default.nix
+++ b/pkgs/applications/networking/instant-messengers/wire-desktop/default.nix
@@ -27,7 +27,7 @@ let
     x86_64-linux = "3.30.3018";
   }.${system} or throwSystem;
 
-  sha256 = {
+  hash = {
     x86_64-darwin = "sha256-TQEzZ7jWdhS0ehAjGJCBD3bTwrp77rajsmnZZ/T752s=";
     x86_64-linux = "sha256-46WjFA+E9M7RfTOM/Xoho+9ooToSgQiZaMlcZ3lJvBQ=";
   }.${system} or throwSystem;
@@ -66,7 +66,7 @@ let
     src = fetchurl {
       url = "https://wire-app.wire.com/linux/debian/pool/main/"
         + "Wire-${version}_amd64.deb";
-      inherit sha256;
+      inherit hash;
     };
 
     desktopItem = makeDesktopItem {
@@ -134,7 +134,7 @@ let
     src = fetchurl {
       url = "https://github.com/wireapp/wire-desktop/releases/download/"
         + "macos%2F${version}/Wire.pkg";
-      inherit sha256;
+      inherit hash;
     };
 
     buildInputs = [
