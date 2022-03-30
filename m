From: "Matt Whiteley" <mattwhiteley@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 08/10] Remove unnecessary conditional
Date: Wed, 30 Mar 2022 14:57:14 +0000
Message-ID: <166428.patch.f2ff2227a980@nixpkgs.nixlore.dev>
In-Reply-To: <166428@nixpkgs.nixlore.dev>
References: <166428@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/166428/commits/f2ff2227a980e531d10fe4e219a19f0fa609f942
X-GitHub-Login: whiteley
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../networking/instant-messengers/zoom-us/default.nix           | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/networking/instant-messengers/zoom-us/default.nix b/pkgs/applications/networking/instant-messengers/zoom-us/default.nix
index 6d547a3220ef..37c349819070 100644
--- a/pkgs/applications/networking/instant-messengers/zoom-us/default.nix
+++ b/pkgs/applications/networking/instant-messengers/zoom-us/default.nix
@@ -92,7 +92,7 @@ stdenv.mkDerivation rec {
 
   src = srcs.${stdenv.hostPlatform.system};
 
-  dontUnpack = if stdenv.isLinux then true else false;
+  dontUnpack = stdenv.isLinux;
   unpackPhase = lib.optionalString stdenv.isDarwin ''
     xar -xf $src
     zcat < zoomus.pkg/Payload | cpio -i
