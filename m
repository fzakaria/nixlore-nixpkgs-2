From: "matthewcroughan" <matt@croughan.sh>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] discord-sh: unstable-2022-05-19 -> 2.0.0
Date: Tue, 23 May 2023 05:09:54 +0000
Message-ID: <233548.patch.c904468ae495@nixpkgs.nixlore.dev>
In-Reply-To: <233548@nixpkgs.nixlore.dev>
References: <233548@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/233548/commits/c904468ae4950ca68753fa49cb7e9acd02a18c07
X-GitHub-Login: MatthewCroughan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/networking/discord-sh/default.nix | 12 ++++++------
 1 file changed, 6 insertions(+), 6 deletions(-)

diff --git a/pkgs/tools/networking/discord-sh/default.nix b/pkgs/tools/networking/discord-sh/default.nix
index 98696fad0780..50e84034428d 100644
--- a/pkgs/tools/networking/discord-sh/default.nix
+++ b/pkgs/tools/networking/discord-sh/default.nix
@@ -1,14 +1,14 @@
-{ lib, stdenvNoCC, fetchFromGitHub, makeWrapper, curl, jq, coreutils }:
+{ lib, stdenvNoCC, fetchFromGitHub, makeWrapper, curl, jq, coreutils, file }:
 
-stdenvNoCC.mkDerivation {
+stdenvNoCC.mkDerivation rec {
   pname = "discord-sh";
-  version = "unstable-2022-05-19";
+  version = "2.0.0";
 
   src = fetchFromGitHub {
     owner = "ChaoticWeg";
     repo = "discord.sh";
-    rev = "6aaea548f88eb48b7adeef824fbddac1c4749447";
-    sha256 = "sha256-RoPhn/Ot4ID1nEbZEz1bd2iq8g7mU2e7kwNRvZOD/pc=";
+    rev = "v${version}";
+    sha256 = "sha256-ZOGhwR9xFzkm+q0Gm8mSXZ9toXG4xGPNwBQMCVanCbY=";
   };
 
   # ignore Makefile by disabling buildPhase. Upstream Makefile tries to download
@@ -36,7 +36,7 @@ stdenvNoCC.mkDerivation {
     runHook preInstall
     install -Dm555 discord.sh $out/bin/discord.sh
     wrapProgram $out/bin/discord.sh \
-      --set PATH "${lib.makeBinPath [ curl jq coreutils ]}"
+      --set PATH "${lib.makeBinPath [ curl jq coreutils file ]}"
     runHook postInstall
   '';
 
