From: "toonn" <toonn@toonn.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 50/54] cups: Only apply patch for appropriate version
Date: Wed, 09 Jun 2021 22:28:27 +0000
Message-ID: <126411.patch.799a69c96876@nixpkgs.nixlore.dev>
In-Reply-To: <126411@nixpkgs.nixlore.dev>
References: <126411@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/126411/commits/799a69c9687616aa72e3b187416892c0368bbefc
X-GitHub-Login: toonn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/misc/cups/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/misc/cups/default.nix b/pkgs/misc/cups/default.nix
index 7c23d44bfc9f..bbada33054d3 100644
--- a/pkgs/misc/cups/default.nix
+++ b/pkgs/misc/cups/default.nix
@@ -40,7 +40,7 @@ stdenv.mkDerivation rec {
 
   outputs = [ "out" "lib" "dev" "man" ];
 
-  patches = [ ./0001-TargetConditionals.patch ];
+  patches = lib.optional (version == "2.2.6") ./0001-TargetConditionals.patch;
 
   postPatch = ''
     substituteInPlace cups/testfile.c \
