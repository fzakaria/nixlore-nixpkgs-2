From: "figsoda" <figsoda@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] wander: remove unused fetchpatch
Date: Sun, 11 Dec 2022 18:36:03 +0000
Message-ID: <205662.patch.9d32b64dee77@nixpkgs.nixlore.dev>
In-Reply-To: <205662@nixpkgs.nixlore.dev>
References: <205662@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/205662/commits/9d32b64dee775d2bb8ade10fff2bfab84995272e
X-GitHub-Login: figsoda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/admin/wander/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/tools/admin/wander/default.nix b/pkgs/tools/admin/wander/default.nix
index 63335c385f9b..21bfc34ea82e 100644
--- a/pkgs/tools/admin/wander/default.nix
+++ b/pkgs/tools/admin/wander/default.nix
@@ -1,4 +1,4 @@
-{ wander, buildGoModule, fetchFromGitHub, fetchpatch, installShellFiles, lib, testers }:
+{ lib, buildGoModule, fetchFromGitHub, installShellFiles, testers, wander }:
 
 buildGoModule rec {
   pname = "wander";
@@ -13,7 +13,7 @@ buildGoModule rec {
 
   vendorSha256 = "sha256-iTaZ5/0UrLJ3JE3FwQpvjKKrhqklG4n1WFTJhWfj/rI=";
 
-  ldflags = [ "-X github.com/robinovitch61/wander/cmd.Version=v${version}" ];
+  ldflags = [ "-s" "-w" "-X=github.com/robinovitch61/wander/cmd.Version=v${version}" ];
 
   nativeBuildInputs = [ installShellFiles ];
 
