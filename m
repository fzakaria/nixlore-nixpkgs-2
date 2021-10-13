From: "Jakobu5" <32122722+Jakobu5@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 08/14] nzyme: apply suggestions from code review
Date: Wed, 13 Oct 2021 10:01:39 +0000
Message-ID: <141480.patch.f62f2dce9a0e@nixpkgs.nixlore.dev>
In-Reply-To: <141480@nixpkgs.nixlore.dev>
References: <141480@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/141480/commits/f62f2dce9a0e6cf8703a969a33014a8417af045f
X-GitHub-Login: Jakobu5
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: applePrincess <appleprincess@appleprincess.io>
---
 pkgs/servers/web-apps/nzyme/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/servers/web-apps/nzyme/default.nix b/pkgs/servers/web-apps/nzyme/default.nix
index ee7b2bbe0e19..8c1319c0f4a8 100644
--- a/pkgs/servers/web-apps/nzyme/default.nix
+++ b/pkgs/servers/web-apps/nzyme/default.nix
@@ -3,18 +3,18 @@
 
 { stdenv, lib, fetchurl, jre }:
 stdenv.mkDerivation rec {
-    name = "nzyme-${version}";
+    pname = "nzyme";
     version = "1.1.1";
 
     builder = ./builder.sh;
 
     src = fetchurl {
-        url = "https://assets.nzyme.org/releases/nzyme-1.1.1.jar";
+        url = "https://assets.nzyme.org/releases/${pname}-${version}.jar";
         sha256 = "1ygbblgqqwad389g2szabdacc218b4bvm240fk4l73x7w8halr9b";
     };
 
     buildInputs = [ ];
-    unpackPhase = "";
+    dontUnpack = true;
     inherit jre;
 
     meta = {
