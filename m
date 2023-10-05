From: "Markus Theil" <theil.markus@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] frr: fix cross compilation
Date: Thu, 05 Oct 2023 12:22:02 +0000
Message-ID: <259174.patch.387d9b6b3187@nixpkgs.nixlore.dev>
In-Reply-To: <259174@nixpkgs.nixlore.dev>
References: <259174@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/259174/commits/387d9b6b3187a122f06e0c1bd1cd6cb6e1995161
X-GitHub-Login: thillux
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

protobufc is also needed as nativeBuildInput in order for
cross compilation to work. Tested for aarch64.

Signed-off-by: Markus Theil <theil.markus@gmail.com>
---
 pkgs/servers/frr/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/servers/frr/default.nix b/pkgs/servers/frr/default.nix
index d6d016b5e4be..bce35e72496a 100644
--- a/pkgs/servers/frr/default.nix
+++ b/pkgs/servers/frr/default.nix
@@ -102,6 +102,7 @@ stdenv.mkDerivation rec {
     pkg-config
     python3.pkgs.sphinx
     texinfo
+    protobufc
   ];
 
   buildInputs = [
