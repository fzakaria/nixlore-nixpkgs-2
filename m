From: "Eliza Velasquez" <4576666+elizagamedev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] anki-bin: change SSL cert path to cacert package
Date: Tue, 04 Oct 2022 02:06:56 +0000
Message-ID: <194335.patch.6eb758422ca7@nixpkgs.nixlore.dev>
In-Reply-To: <194335@nixpkgs.nixlore.dev>
References: <194335@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/194335/commits/6eb758422ca70f6b11f15268b0357cd82ccd558b
X-GitHub-Login: elizagamedev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/games/anki/bin.nix | 10 ++++++++--
 1 file changed, 8 insertions(+), 2 deletions(-)

diff --git a/pkgs/games/anki/bin.nix b/pkgs/games/anki/bin.nix
index a124dd9d40fd..895ab1ffda2e 100644
--- a/pkgs/games/anki/bin.nix
+++ b/pkgs/games/anki/bin.nix
@@ -1,4 +1,4 @@
-{ fetchurl, stdenv, lib, buildFHSUserEnv, appimageTools, writeShellScript, anki, undmg, zstd }:
+{ fetchurl, stdenv, lib, buildFHSUserEnv, appimageTools, writeShellScript, anki, undmg, zstd, cacert }:
 
 let
   pname = "anki-bin";
@@ -57,8 +57,14 @@ if stdenv.isLinux then buildFHSUserEnv (appimageTools.defaultFhsEnvArgs // {
   # Dependencies of anki
   targetPkgs = pkgs: (with pkgs; [ xorg.libxkbfile krb5 ]);
 
+  # The run script tests several well-known paths for CA bundles and sets
+  # SSL_CERT_FILE accordingly to the first one it finds. This is done to work
+  # around a bug in certain Anki addons that arises due to an interaction Nix.
+  # See #194335.
   runScript = writeShellScript "anki-wrapper.sh" ''
-    export SSL_CERT_FILE=/etc/ssl/certs/ca-bundle.crt
+    if [ ! -v SSL_CERT_FILE ]; then
+      export SSL_CERT_FILE=${cacert}/etc/ssl/certs/ca-bundle.crt
+    fi
     exec ${unpacked}/bin/anki
   '';
 
