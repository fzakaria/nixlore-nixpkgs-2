From: "Andrei Boar" <andrey.boar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 05/16] bob: add comment to explain why tests are disabled
Date: Mon, 05 Sep 2022 09:55:04 +0000
Message-ID: <189832.patch.96be404c9031@nixpkgs.nixlore.dev>
In-Reply-To: <189832@nixpkgs.nixlore.dev>
References: <189832@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/189832/commits/96be404c903129612b66b8691fda9ca62483fe89
X-GitHub-Login: zuzuleinen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tools/build-managers/bob/default.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/tools/build-managers/bob/default.nix b/pkgs/development/tools/build-managers/bob/default.nix
index b43c71217c22..dd41859cc365 100644
--- a/pkgs/development/tools/build-managers/bob/default.nix
+++ b/pkgs/development/tools/build-managers/bob/default.nix
@@ -1,4 +1,4 @@
-{ lib, buildGoModule, fetchFromGitHub }:
+{ lib, buildGoModule, fetchFromGitHub, git }:
 
 buildGoModule rec {
   pname = "bob";
@@ -15,6 +15,7 @@ buildGoModule rec {
 
   excludedPackages = ["example/server-db" "test/e2e"];
 
+  # tests require network access
   doCheck = false;
 
   meta = with lib; {
