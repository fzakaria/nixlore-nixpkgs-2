From: "Philipp" <philipp+dev@xndr.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] wine-staging: Move staging patches to prePatch
Date: Mon, 27 Sep 2021 16:06:38 +0000
Message-ID: <139641.patch.52f22edb9cdd@nixpkgs.nixlore.dev>
In-Reply-To: <139641@nixpkgs.nixlore.dev>
References: <139641@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/139641/commits/52f22edb9cdd2beb1ec37c80913c5fab1f73dd47
X-GitHub-Login: pstn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/misc/emulators/wine/staging.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/misc/emulators/wine/staging.nix b/pkgs/misc/emulators/wine/staging.nix
index abfc4f832a3b..c6bdb4012457 100644
--- a/pkgs/misc/emulators/wine/staging.nix
+++ b/pkgs/misc/emulators/wine/staging.nix
@@ -12,7 +12,7 @@ in assert lib.getVersion wineUnstable == patch.version;
 
   name = "${self.name}-staging";
 
-  postPatch = self.postPatch or "" + ''
+  prePatch = self.prePatch or "" + ''
     patchShebangs tools
     cp -r ${patch}/patches .
     chmod +w patches
