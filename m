From: "Felix Singer" <felixsinger@posteo.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] coreboot-toolchain: Set pname instead of name
Date: Fri, 08 Oct 2021 02:39:41 +0000
Message-ID: <140920.patch.6d7fd894532f@nixpkgs.nixlore.dev>
In-Reply-To: <140920@nixpkgs.nixlore.dev>
References: <140920@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/140920/commits/6d7fd894532f094b6d60267c3f340b3e0a671e9b
X-GitHub-Login: felixsinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Set `pname` instead of `name` since `name` is derived from
`${pname}-${version}`.

Signed-off-by: Felix Singer <felixsinger@posteo.net>
---
 pkgs/development/tools/misc/coreboot-toolchain/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/tools/misc/coreboot-toolchain/default.nix b/pkgs/development/tools/misc/coreboot-toolchain/default.nix
index 3c22e0d64ebc..c8f1a3e420a2 100644
--- a/pkgs/development/tools/misc/coreboot-toolchain/default.nix
+++ b/pkgs/development/tools/misc/coreboot-toolchain/default.nix
@@ -62,7 +62,7 @@ let
     sha256 = "0viw2x4ckjwiylb92w85k06b0g9pmamjy2yqs7fxfqbmfadkf1yr";
   };
 in stdenvNoCC.mkDerivation rec {
-  name = "coreboot-toolchain";
+  pname = "coreboot-toolchain";
   version = version_coreboot;
   src = tar_coreboot;
 
