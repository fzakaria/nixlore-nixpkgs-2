From: "Jonathan Ringer" <jonringer117@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/8] houdini: remove hydra platforms as src cannot be fetched
Date: Tue, 19 Jan 2021 03:17:11 +0000
Message-ID: <109887.patch.468c1a0d6003@nixpkgs.nixlore.dev>
In-Reply-To: <109887@nixpkgs.nixlore.dev>
References: <109887@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/109887/commits/468c1a0d6003795e8660356642936f4bad7a494a
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/misc/houdini/runtime.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/applications/misc/houdini/runtime.nix b/pkgs/applications/misc/houdini/runtime.nix
index 9e92a2c6659b..b1c7949d258c 100644
--- a/pkgs/applications/misc/houdini/runtime.nix
+++ b/pkgs/applications/misc/houdini/runtime.nix
@@ -81,6 +81,7 @@ stdenv.mkDerivation rec {
     homepage = "https://www.sidefx.com";
     license = lib.licenses.unfree;
     platforms = lib.platforms.linux;
+    hydraPlatforms = [ ]; # requireFile src's should be excluded
     maintainers = [ lib.maintainers.canndrew ];
   };
 }
