From: "Rick van Schijndel" <rol3517@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] libshout: ensure pkg-config file is generated when cross-compiling
Date: Thu, 02 Jun 2022 05:21:52 +0000
Message-ID: <175890.patch.dcc5de94d94f@nixpkgs.nixlore.dev>
In-Reply-To: <175890@nixpkgs.nixlore.dev>
References: <175890@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/175890/commits/dcc5de94d94f0adc02f06f3e98a5bfcf1c489da6
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit ed59f12ad5004f7918bc0228acee6fd576d0970d)
---
 pkgs/development/libraries/libshout/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/libraries/libshout/default.nix b/pkgs/development/libraries/libshout/default.nix
index 07025b26eea0..400c9b25f78c 100644
--- a/pkgs/development/libraries/libshout/default.nix
+++ b/pkgs/development/libraries/libshout/default.nix
@@ -14,6 +14,7 @@ stdenv.mkDerivation rec {
 
   outputs = [ "out" "dev" "doc" ];
 
+  depsBuildBuild = [ pkg-config ];
   nativeBuildInputs = [ pkg-config ];
   propagatedBuildInputs = [ libvorbis libtheora speex ];
 
