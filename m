From: "dan4ik" <6057430gu@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/5] vk-cli: fix default.nix
Date: Thu, 01 Jul 2021 16:54:53 +0000
Message-ID: <128906.patch.10796693a505@nixpkgs.nixlore.dev>
In-Reply-To: <128906@nixpkgs.nixlore.dev>
References: <128906@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/128906/commits/10796693a5052802e4fe215f01271ee2675a31e0
X-GitHub-Login: dan4ik605743
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../instant-messengers/vk-cli/default.nix     | 19 ++++++-------------
 1 file changed, 6 insertions(+), 13 deletions(-)

diff --git a/pkgs/applications/networking/instant-messengers/vk-cli/default.nix b/pkgs/applications/networking/instant-messengers/vk-cli/default.nix
index 1012727bc904..9b155f5e763d 100644
--- a/pkgs/applications/networking/instant-messengers/vk-cli/default.nix
+++ b/pkgs/applications/networking/instant-messengers/vk-cli/default.nix
@@ -1,7 +1,7 @@
 { stdenv
 , lib
 , fetchurl
-, curlFull
+, curl
 , zulip
 , p7zip
 , glibc
@@ -23,7 +23,7 @@ stdenv.mkDerivation rec {
   ];
 
   buildInputs = [
-    curlFull
+    curl
     ncurses
     openssl
   ];
@@ -39,18 +39,11 @@ stdenv.mkDerivation rec {
     install -D vk-cli --target-directory=$out/bin/
   '';
 
-  postFixup = let
-    libPath = lib.makeLibraryPath [
-      curlFull
-      zulip
-      glibc
-    ];
-  in ''
-    patchelf \
+  postFixup = ''
+    patchelf $out/bin/vk-cli \
     --set-interpreter "$(cat $NIX_CC/nix-support/dynamic-linker)" \
-    --set-rpath "${libPath}" \
-    $out/bin/vk-cli
-    '';
+    --set-rpath "${lib.makeLibraryPath [ curl zulip glibc ]}"
+  '';
 
   meta = with lib; {
     description = "A console (ncurses) client for vk.com written in D";
