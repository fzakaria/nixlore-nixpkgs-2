From: "Alexander Nortung" <alex_nortung@live.dk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] xmrig: etc
Date: Sat, 04 Sep 2021 20:32:35 +0000
Message-ID: <136721.patch.b3a4f4e49200@nixpkgs.nixlore.dev>
In-Reply-To: <136721@nixpkgs.nixlore.dev>
References: <136721@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/136721/commits/b3a4f4e49200b2897cb611ab835186e3b09da2bf
X-GitHub-Login: Alexnortung
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

By default xmrig looks for a config file in the nix-store. This change makes it possible to override configFile argument which will write the `config.json` file.

I am still new to nix and nixpkgs and I do not know if this is the desired way to make this work, please let me know if should be done in some other way.
---
 pkgs/applications/misc/xmrig/default.nix | 9 ++++++++-
 1 file changed, 8 insertions(+), 1 deletion(-)

diff --git a/pkgs/applications/misc/xmrig/default.nix b/pkgs/applications/misc/xmrig/default.nix
index affce3a71aaa..640eb0cdb896 100644
--- a/pkgs/applications/misc/xmrig/default.nix
+++ b/pkgs/applications/misc/xmrig/default.nix
@@ -1,7 +1,14 @@
 { stdenv, lib, fetchFromGitHub, cmake, libuv, libmicrohttpd, openssl, hwloc
+, writeText
+, configFile ? null
 , donateLevel ? 0
 }:
 
+let
+  configFileWriteCommand = if configFile != null then ''
+    echo "${configFile}" > $out/bin/config.json
+  '' else "";
+in
 stdenv.mkDerivation rec {
   pname = "xmrig";
   version = "6.14.0";
@@ -25,7 +32,7 @@ stdenv.mkDerivation rec {
 
   installPhase = ''
     install -vD xmrig $out/bin/xmrig
-  '';
+  '' + configFileWriteCommand;
 
   meta = with lib; {
     description = "Monero (XMR) CPU miner";
