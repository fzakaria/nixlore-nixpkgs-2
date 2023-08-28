From: =?utf-8?q?Vladim=C3=ADr_=C4=8Cun=C3=A1t?= <v@cunat.cz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] warzone2100: fixup build after vulkan update
Date: Mon, 28 Aug 2023 05:59:07 +0000
Message-ID: <251908.patch.bffe2f189eb5@nixpkgs.nixlore.dev>
In-Reply-To: <251908@nixpkgs.nixlore.dev>
References: <251908@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/251908/commits/bffe2f189eb5b9bb50a80a075b209caf5bb24e4a
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/games/warzone2100/default.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/games/warzone2100/default.nix b/pkgs/games/warzone2100/default.nix
index c312753763b88..22a2be3083482 100644
--- a/pkgs/games/warzone2100/default.nix
+++ b/pkgs/games/warzone2100/default.nix
@@ -88,6 +88,9 @@ stdenv.mkDerivation rec {
                       --replace '"which "' '"${which}/bin/which "'
     substituteInPlace lib/exceptionhandler/exceptionhandler.cpp \
                       --replace "which %s" "${which}/bin/which %s"
+    # https://github.com/Warzone2100/warzone2100/pull/3353
+    substituteInPlace lib/ivis_opengl/gfx_api_vk.cpp \
+      --replace vk::throwResultException vk::detail::throwResultException
   '';
 
   cmakeFlags = [
