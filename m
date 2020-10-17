From: "Doron Behar" <doron.behar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libplacebo: Take out glslang patch not needed after #94049
Date: Sat, 17 Oct 2020 13:49:42 +0000
Message-ID: <100825.patch.d8b5d9ae4e86@nixpkgs.nixlore.dev>
In-Reply-To: <100825@nixpkgs.nixlore.dev>
References: <100825@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/100825/commits/d8b5d9ae4e867dd67a89f7258211f4baf089da3f
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

From some reason, if we take this patch out, libplacebo builds fine, and
mpv is again usable.
---
 pkgs/development/libraries/libplacebo/default.nix | 4 ----
 1 file changed, 4 deletions(-)

diff --git a/pkgs/development/libraries/libplacebo/default.nix b/pkgs/development/libraries/libplacebo/default.nix
index dc3e5e30c743..0b36efa189bb 100644
--- a/pkgs/development/libraries/libplacebo/default.nix
+++ b/pkgs/development/libraries/libplacebo/default.nix
@@ -31,10 +31,6 @@ stdenv.mkDerivation rec {
       url = "https://code.videolan.org/videolan/libplacebo/-/commit/523056828ab86c2f17ea65f432424d48b6fdd389.patch";
       sha256 = "051vhd0l3yad1fzn5zayi08kqs9an9j8p7m63kgqyfv1ksnydpcs";
     })
-    (fetchpatch {
-      url = "https://code.videolan.org/videolan/libplacebo/-/commit/82e3be1839379791b58e98eb049415b42888d5b0.patch";
-      sha256 = "0nklj9gfiwkbbj6wfm1ck33hphaxrvzb84c4h2nfj88bapnlm90l";
-    })
   ];
 
   nativeBuildInputs = [
