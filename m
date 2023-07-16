From: "Michael Raskin" <7c6f434c@mail.ru>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] curl-impersonate-bin: 0.5.3 -> 0.5.4; follow upstream on platforms
Date: Sun, 16 Jul 2023 16:58:04 +0000
Message-ID: <243827.patch.3acf75aaeb67@nixpkgs.nixlore.dev>
In-Reply-To: <243827@nixpkgs.nixlore.dev>
References: <243827@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/243827/commits/3acf75aaeb67d7dd084706a9ee11fad904a0a716
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../networking/curl-impersonate/default.nix   | 25 ++++++++++++++++---
 1 file changed, 21 insertions(+), 4 deletions(-)

diff --git a/pkgs/tools/networking/curl-impersonate/default.nix b/pkgs/tools/networking/curl-impersonate/default.nix
index e00b1a77ef2b..ba7cb54644bf 100644
--- a/pkgs/tools/networking/curl-impersonate/default.nix
+++ b/pkgs/tools/networking/curl-impersonate/default.nix
@@ -1,12 +1,24 @@
 #TODO: It should be possible to build this from source, but it's currently a lot faster to just package the binaries.
 { lib, stdenv, fetchzip, zlib, autoPatchelfHook }:
+let
+  platformNames = {
+    "x86_64-linux" = "x86_64-linux-gnu";
+    "aarch64-linux" = "aarch64-linux-gnu";
+    "x86_64-darwin" = "x86_64-macos";
+  };
+  hashes = {
+    "x86_64-linux" = "sha256-HrP+bwY9LCL6v0l/ZTjAIRmliCV4cMjr/E5ANPSEnMo=";
+    "aarch64-linux" = "sha256-g44HjTceaHsJpS/tYi5VEwShYa9Z8xuXKOd2c1urBPw=";
+    "x86_64-darwin" = "sha256-9c9lbNTMnlw2OMb+EgeK4beKey/nAxTGKccWdhC3v34=";
+  };
+in
 stdenv.mkDerivation rec {
   pname = "curl-impersonate-bin";
-  version = "v0.5.3";
+  version = "0.5.4";
 
   src = fetchzip {
-    url = "https://github.com/lwthiker/curl-impersonate/releases/download/${version}/curl-impersonate-${version}.x86_64-linux-gnu.tar.gz";
-    sha256 = "sha256-+cH1swAIadIrWG9anzf0dcW6qyBjcKsUHFWdv75F49g=";
+    url = "https://github.com/lwthiker/curl-impersonate/releases/download/v${version}/curl-impersonate-v${version}.${platformNames.${stdenv.system}}.tar.gz";
+    hash = hashes.${stdenv.system};
     stripRoot = false;
   };
 
@@ -17,11 +29,16 @@ stdenv.mkDerivation rec {
     cp * $out/bin
   '';
 
+  installCheckPhase = ''
+    $( ls "$out/bin"/curl_chrome* | head -n 1 ) --version
+  '';
+  doInstallCheck = true;
+
   meta = with lib; {
     description = "curl-impersonate: A special build of curl that can impersonate Chrome & Firefox ";
     homepage = "https://github.com/lwthiker/curl-impersonate";
     license = with licenses; [ curl mit ];
     maintainers = with maintainers; [ deliciouslytyped ];
-    platforms = platforms.linux; #TODO I'm unsure about the restrictions here, feel free to expand the platforms it if it works elsewhere.
+    platforms = lib.attrNames platformNames;
   };
 }
