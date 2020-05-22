From: =?utf-8?q?Jos=C3=A9_Romildo_Malaquias?= <malaquias@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 10/12] enlightenment.enlightenment: do not explicitly enable parallel building
Date: Fri, 22 May 2020 11:32:58 +0000
Message-ID: <88603.patch.eec1f2ac5372@nixpkgs.nixlore.dev>
In-Reply-To: <88603@nixpkgs.nixlore.dev>
References: <88603@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/88603/commits/eec1f2ac5372c9b9148368a7ee4a5c3b2b358ff7
X-GitHub-Login: romildo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

By default enableParallelBuilding is already enabled when building
with meson.
---
 pkgs/desktops/enlightenment/enlightenment.nix | 2 --
 1 file changed, 2 deletions(-)

diff --git a/pkgs/desktops/enlightenment/enlightenment.nix b/pkgs/desktops/enlightenment/enlightenment.nix
index d8d3a9cf506f..7eb9c66b3121 100644
--- a/pkgs/desktops/enlightenment/enlightenment.nix
+++ b/pkgs/desktops/enlightenment/enlightenment.nix
@@ -73,8 +73,6 @@ stdenv.mkDerivation rec {
     "-D systemdunitdir=lib/systemd/user"
   ];
 
-  enableParallelBuilding = true;
-
   passthru.providedSessions = [ "enlightenment" ];
 
   meta = with stdenv.lib; {
