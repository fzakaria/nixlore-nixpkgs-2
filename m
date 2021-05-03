From: "Zach" <zach@hipcreativeinc.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/5] use version number as rev for git source
Date: Mon, 03 May 2021 03:37:06 +0000
Message-ID: <121555.patch.9854504df891@nixpkgs.nixlore.dev>
In-Reply-To: <121555@nixpkgs.nixlore.dev>
References: <121555@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121555/commits/9854504df89126c02253a20b714192f71780d090
X-GitHub-Login: ydlr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tools/mix2nix/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/tools/mix2nix/default.nix b/pkgs/development/tools/mix2nix/default.nix
index 44e4762c23a2..e814f44757f0 100644
--- a/pkgs/development/tools/mix2nix/default.nix
+++ b/pkgs/development/tools/mix2nix/default.nix
@@ -1,13 +1,13 @@
 { stdenv, lib, fetchFromGitHub, elixir, erlang }:
 
-stdenv.mkDerivation {
+stdenv.mkDerivation rec {
   pname = "mix2nix";
   version = "0.1.3";
 
   src = fetchFromGitHub {
     owner = "ydlr";
     repo = "mix2nix";
-    rev = "66c277bdffb93da9a63e3f1ea42432a73e572b51";
+    rev = version;
     sha256 = "11qn80im5zfbx25ibxqrgi90mglf8pnsmrqsami633mcf2gvj2hy";
   };
 
