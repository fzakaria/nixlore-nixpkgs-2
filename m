From: "AndersonTorres" <torres.anderson.85@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] arcanPackages.prio: use stdenvNoCC instead of stdenv
Date: Sun, 16 Oct 2022 05:28:12 +0000
Message-ID: <196236.patch.57754c972da3@nixpkgs.nixlore.dev>
In-Reply-To: <196236@nixpkgs.nixlore.dev>
References: <196236@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/196236/commits/57754c972da39f793425fb05443bac8634392534
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It is merely a set of Lua files to be consumed by the Arcan launcher. No
compiler is needed here.
---
 pkgs/desktops/arcan/prio/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/desktops/arcan/prio/default.nix b/pkgs/desktops/arcan/prio/default.nix
index cc5bef3c3ef8..03a8f05908b5 100644
--- a/pkgs/desktops/arcan/prio/default.nix
+++ b/pkgs/desktops/arcan/prio/default.nix
@@ -1,9 +1,9 @@
 { lib
-, stdenv
+, stdenvNoCC
 , fetchFromGitHub
 }:
 
-stdenv.mkDerivation (finalPackages: {
+stdenvNoCC.mkDerivation (finalPackages: {
   pname = "prio";
   version = "unstable-2018-09-13";
 
