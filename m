From: =?utf-8?q?L=C3=A1szl=C3=B3_Vask=C3=B3?= <1771332+vlaci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] enchant: explicitly enable required providers
Date: Tue, 28 Mar 2023 22:38:55 +0000
Message-ID: <223650.patch.fb0b48d3af00@nixpkgs.nixlore.dev>
In-Reply-To: <223650@nixpkgs.nixlore.dev>
References: <223650@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/223650/commits/fb0b48d3af008ab589b38f578d8894c6956d0c6b
X-GitHub-Login: vlaci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

leaving provider detection to the build process is error-prone, as a
missing or invalid dependency will just result in the derivation being
built without it enabled.

As of now, the nuspell provider is not buildable:

    configure: error: --with-nuspell was given, but test(s) for nuspell failed
---
 pkgs/development/libraries/enchant/2.x.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/development/libraries/enchant/2.x.nix b/pkgs/development/libraries/enchant/2.x.nix
index e3975dd0c31e..4c52a164f7cc 100644
--- a/pkgs/development/libraries/enchant/2.x.nix
+++ b/pkgs/development/libraries/enchant/2.x.nix
@@ -46,6 +46,10 @@ stdenv.mkDerivation rec {
 
   configureFlags = [
     "--enable-relocatable" # needed for tests
+    "--with-aspell"
+    "--with-hspell"
+    "--with-hunspell"
+    "--with-nuspell"
   ];
 
   meta = with lib; {
