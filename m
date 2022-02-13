From: "Jonathan Ringer" <jonringer117@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] lv2: add pipewire test
Date: Sun, 13 Feb 2022 18:26:12 +0000
Message-ID: <159875.patch.0aff498c40c3@nixpkgs.nixlore.dev>
In-Reply-To: <159875@nixpkgs.nixlore.dev>
References: <159875@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/159875/commits/0aff498c40c366ce1ec76ea7d85c445061ece8f6
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

; Conflicts:
;	pkgs/development/libraries/audio/lv2/default.nix
---
 pkgs/development/libraries/audio/lv2/default.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/development/libraries/audio/lv2/default.nix b/pkgs/development/libraries/audio/lv2/default.nix
index 3a093ee3def8..8acb43423727 100644
--- a/pkgs/development/libraries/audio/lv2/default.nix
+++ b/pkgs/development/libraries/audio/lv2/default.nix
@@ -5,6 +5,7 @@
 , pkg-config
 , python3
 , wafHook
+, pipewire
 }:
 
 stdenv.mkDerivation rec {
@@ -30,6 +31,10 @@ stdenv.mkDerivation rec {
     "--lv2dir=${placeholder "out"}/lib/lv2"
   ];
 
+  passthru.tests = {
+    inherit pipewire;
+  };
+
   meta = with lib; {
     homepage = "https://lv2plug.in";
     description = "A plugin standard for audio systems";
