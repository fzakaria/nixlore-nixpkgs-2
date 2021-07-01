From: "dan4ik" <6057430gu@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] vk-cli: fix default.nix
Date: Thu, 01 Jul 2021 16:54:55 +0000
Message-ID: <128906.patch.8d20c4874909@nixpkgs.nixlore.dev>
In-Reply-To: <128906@nixpkgs.nixlore.dev>
References: <128906@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/128906/commits/8d20c48749091026c3047d44d57e7a6e838607a8
X-GitHub-Login: dan4ik605743
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../networking/instant-messengers/vk-cli/default.nix       | 7 ++++---
 1 file changed, 4 insertions(+), 3 deletions(-)

diff --git a/pkgs/applications/networking/instant-messengers/vk-cli/default.nix b/pkgs/applications/networking/instant-messengers/vk-cli/default.nix
index 9b155f5e763d..62d4bef9a03a 100644
--- a/pkgs/applications/networking/instant-messengers/vk-cli/default.nix
+++ b/pkgs/applications/networking/instant-messengers/vk-cli/default.nix
@@ -14,7 +14,7 @@ stdenv.mkDerivation rec {
   version = "0.7.6";
 
   src = fetchurl {
-    url = "https://github.com/vk-cli/vk/releases/download/${version}/vk-0.7.6-64-bin.7z";
+    url = "https://github.com/vk-cli/vk/releases/download/${version}/vk-${version}-64-bin.7z";
     sha256 = "sha256-Y40oLjddunrd7ZF1JbCcgjSCn8jFTubq69jhAVxInXw=";
   };
 
@@ -35,7 +35,7 @@ stdenv.mkDerivation rec {
 
   installPhase = ''
     mkdir -p $out/bin/
-    mv $TMP/vk-0.7.6-64-bin vk-cli
+    mv $TMP/vk-${version}-64-bin vk-cli
     install -D vk-cli --target-directory=$out/bin/
   '';
 
@@ -47,8 +47,9 @@ stdenv.mkDerivation rec {
 
   meta = with lib; {
     description = "A console (ncurses) client for vk.com written in D";
+    homepage = "https://github.com/vk-cli/vk";
     license = licenses.asl20;
     maintainers = with maintainers; [ dan4ik605743 ];
-    homepage = "https://github.com/vk-cli/vk";
+    platforms = [ "x86_64-linux" ];
   };
 }
