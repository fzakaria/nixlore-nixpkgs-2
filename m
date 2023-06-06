From: "Zhenge Chen" <me@markle.one>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] openresolv: add gnused and dbus to PATH
Date: Tue, 06 Jun 2023 11:07:45 +0000
Message-ID: <236255.patch.a5758188ce61@nixpkgs.nixlore.dev>
In-Reply-To: <236255@nixpkgs.nixlore.dev>
References: <236255@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/236255/commits/a5758188ce619ed3bf0dddfdc0214c4964d5b43b
X-GitHub-Login: amnore
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Openresolv uses sed and dbus-sed, but these two packages were not present
in PATH.
---
 pkgs/tools/networking/openresolv/default.nix | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/pkgs/tools/networking/openresolv/default.nix b/pkgs/tools/networking/openresolv/default.nix
index f486c903c5d6..fc48177d401c 100644
--- a/pkgs/tools/networking/openresolv/default.nix
+++ b/pkgs/tools/networking/openresolv/default.nix
@@ -1,4 +1,4 @@
-{ lib, stdenv, fetchurl, makeWrapper, coreutils }:
+{ lib, stdenv, fetchurl, makeWrapper, coreutils, gnused, dbus }:
 
 stdenv.mkDerivation rec {
   pname = "openresolv";
@@ -27,7 +27,8 @@ stdenv.mkDerivation rec {
   installFlags = [ "SYSCONFDIR=$(out)/etc" ];
 
   postInstall = ''
-    wrapProgram "$out/sbin/resolvconf" --set PATH "${coreutils}/bin"
+    wrapProgram "$out/sbin/resolvconf" \
+      --set PATH "${coreutils}/bin:${gnused}/bin:${dbus}/bin"
   '';
 
   meta = {
