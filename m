From: "Sandro" <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] Apply suggestions from code review
Date: Sun, 11 Jun 2023 17:40:56 +0000
Message-ID: <237220.patch.2f7018402716@nixpkgs.nixlore.dev>
In-Reply-To: <237220@nixpkgs.nixlore.dev>
References: <237220@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/237220/commits/2f70184027164b8dbf759b036daaf977ef54a67d
X-GitHub-Login: wahjava
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/text/goawk/default.nix | 5 ++---
 1 file changed, 2 insertions(+), 3 deletions(-)

diff --git a/pkgs/tools/text/goawk/default.nix b/pkgs/tools/text/goawk/default.nix
index f3da5980c2ae..c3b6288ecea3 100644
--- a/pkgs/tools/text/goawk/default.nix
+++ b/pkgs/tools/text/goawk/default.nix
@@ -1,9 +1,8 @@
 { buildGoModule, fetchFromGitHub, lib, stdenv, gawk }:
 
-let version = "1.23.3";
-in buildGoModule {
+buildGoModule rec {
   pname = "goawk";
-  inherit version;
+  version = "1.23.3";
 
   src = fetchFromGitHub {
     owner = "benhoyt";
