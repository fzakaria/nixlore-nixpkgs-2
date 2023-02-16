From: "OPNA2608" <christoph.neidahl@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mir: Fix parallelism in checkPhase
Date: Thu, 16 Feb 2023 00:19:13 +0000
Message-ID: <216560.patch.9b4a4c058244@nixpkgs.nixlore.dev>
In-Reply-To: <216560@nixpkgs.nixlore.dev>
References: <216560@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/216560/commits/9b4a4c058244f6b75c72f3fc835b12f19dff4683
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

ptest target is slightly prettier than regular check target but it uses nproc which we don't want
---
 pkgs/servers/mir/default.nix | 2 --
 1 file changed, 2 deletions(-)

diff --git a/pkgs/servers/mir/default.nix b/pkgs/servers/mir/default.nix
index 7d629ddb68e1..9958201c071a 100644
--- a/pkgs/servers/mir/default.nix
+++ b/pkgs/servers/mir/default.nix
@@ -179,8 +179,6 @@ stdenv.mkDerivation rec {
     export XDG_RUNTIME_DIR=/tmp
   '';
 
-  checkTarget = "ptest";
-
   outputs = [ "out" "dev" "doc" ];
 
   passthru = {
