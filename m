From: "Matt Whiteley" <mattwhiteley@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 06/10] false preferred over null on dontUnpack
Date: Wed, 30 Mar 2022 14:57:12 +0000
Message-ID: <166428.patch.3211c5f62879@nixpkgs.nixlore.dev>
In-Reply-To: <166428@nixpkgs.nixlore.dev>
References: <166428@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/166428/commits/3211c5f62879e7a66925292c6a765f9cb9a5573b
X-GitHub-Login: whiteley
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../networking/instant-messengers/zoom-us/default.nix           | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/networking/instant-messengers/zoom-us/default.nix b/pkgs/applications/networking/instant-messengers/zoom-us/default.nix
index 6485c97df172..2bf4b54f6075 100644
--- a/pkgs/applications/networking/instant-messengers/zoom-us/default.nix
+++ b/pkgs/applications/networking/instant-messengers/zoom-us/default.nix
@@ -92,7 +92,7 @@ stdenv.mkDerivation rec {
 
   src = srcs.${stdenv.hostPlatform.system};
 
-  dontUnpack = if stdenv.isLinux then true else null;
+  dontUnpack = if stdenv.isLinux then true else false;
   unpackPhase = lib.optionalString stdenv.isDarwin ''
     xar -xf $src
     zcat < zoomus.pkg/Payload | cpio -i
