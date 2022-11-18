From: "Niols" <niols@niols.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] Link TiMIDIty++ tests to the package
Date: Fri, 18 Nov 2022 23:57:56 +0000
Message-ID: <201828.patch.7713ac827e45@nixpkgs.nixlore.dev>
In-Reply-To: <201828@nixpkgs.nixlore.dev>
References: <201828@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/201828/commits/7713ac827e4556876c26e5b59d6f6df1ce6d5c55
X-GitHub-Login: Niols
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/misc/timidity/default.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/tools/misc/timidity/default.nix b/pkgs/tools/misc/timidity/default.nix
index 6eea29f73a80..f41d3b34971a 100644
--- a/pkgs/tools/misc/timidity/default.nix
+++ b/pkgs/tools/misc/timidity/default.nix
@@ -1,6 +1,7 @@
 { lib
 , stdenv
 , fetchurl
+, nixosTests
 , pkg-config
 , memstreamHook
 , CoreAudio
@@ -102,6 +103,8 @@ stdenv.mkDerivation rec {
   # This fixup step is unnecessary and fails on Darwin
   dontRewriteSymlinks = stdenv.hostPlatform.isDarwin;
 
+  passthru.tests = nixosTests.timidity;
+
   meta = with lib; {
     homepage = "https://sourceforge.net/projects/timidity/";
     license = licenses.gpl2Plus;
