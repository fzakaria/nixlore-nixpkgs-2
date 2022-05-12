From: "Ivan Kozik" <ivan@ludios.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 62/64] zap: improve wording in comment
Date: Thu, 12 May 2022 06:18:35 +0000
Message-ID: <172663.patch.a410e016d843@nixpkgs.nixlore.dev>
In-Reply-To: <172663@nixpkgs.nixlore.dev>
References: <172663@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/172663/commits/a410e016d8436e66dfe17c4daa31231ec20dd055
X-GitHub-Login: ivan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I was going to fix just the "it's own" but decided to replace it
---
 pkgs/tools/networking/zap/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/tools/networking/zap/default.nix b/pkgs/tools/networking/zap/default.nix
index 8fdf8a38f317..32c2a13311c1 100644
--- a/pkgs/tools/networking/zap/default.nix
+++ b/pkgs/tools/networking/zap/default.nix
@@ -13,8 +13,8 @@ stdenv.mkDerivation rec {
   # From https://github.com/zaproxy/zaproxy/blob/master/zap/src/main/java/org/parosproxy/paros/Constant.java
   version_tag = "2010000";
 
-  # Copying config and adding version tag before first use to avoid permission
-  # issues if zap tries to copy config on it's own.
+  # Copy the config and add the version tag before first use, to prevent
+  # zap from trying to copy the config itself and causing a permission error.
   installPhase = ''
     mkdir -p "$out/bin" "$out/share"
     cp -pR . "$out/share/${pname}/"
