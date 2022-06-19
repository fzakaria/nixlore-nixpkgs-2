From: "Rick van Schijndel" <rol3517@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 11/12] pixz: strictDeps (WIP)
Date: Sun, 19 Jun 2022 15:21:32 +0000
Message-ID: <178255.patch.bd9207cbe152@nixpkgs.nixlore.dev>
In-Reply-To: <178255@nixpkgs.nixlore.dev>
References: <178255@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/178255/commits/bd9207cbe1524d90413834e5c0f379968aaa30e3
X-GitHub-Login: Mindavi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Probably some more buildInputs should be moved, but this seems to fix the build at least
---
 pkgs/tools/compression/pixz/default.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/tools/compression/pixz/default.nix b/pkgs/tools/compression/pixz/default.nix
index 9eb1d6539cdf..1619683d6663 100644
--- a/pkgs/tools/compression/pixz/default.nix
+++ b/pkgs/tools/compression/pixz/default.nix
@@ -18,7 +18,8 @@ stdenv.mkDerivation rec {
   pname = "pixz";
   version = "1.0.7";
 
-  nativeBuildInputs = [ pkg-config autoconf automake ];
+  strictDeps = true;
+  nativeBuildInputs = [ pkg-config autoconf automake asciidoc ];
   buildInputs = [
     libtool
     asciidoc
