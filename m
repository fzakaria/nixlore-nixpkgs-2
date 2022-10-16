From: "AndersonTorres" <torres.anderson.85@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] arcanPackages.pipeworld: use stdenvNoCC instead of stdenv
Date: Sun, 16 Oct 2022 05:28:13 +0000
Message-ID: <196236.patch.f5069d7ead7e@nixpkgs.nixlore.dev>
In-Reply-To: <196236@nixpkgs.nixlore.dev>
References: <196236@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/196236/commits/f5069d7ead7e1eb45824b3a18fc9ef409ee55605
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It is merely a set of Lua files to be consumed by the Arcan launcher. No
compiler is needed here.
---
 pkgs/desktops/arcan/pipeworld/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/desktops/arcan/pipeworld/default.nix b/pkgs/desktops/arcan/pipeworld/default.nix
index 6954f157d6e8..1c1c66fd3fb0 100644
--- a/pkgs/desktops/arcan/pipeworld/default.nix
+++ b/pkgs/desktops/arcan/pipeworld/default.nix
@@ -1,9 +1,9 @@
 { lib
-, stdenv
+, stdenvNoCC
 , fetchFromGitHub
 }:
 
-stdenv.mkDerivation (finalPackages: {
+stdenvNoCC.mkDerivation (finalPackages: {
   pname = "pipeworld";
   version = "unstable-2022-04-03";
 
