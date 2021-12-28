From: "Alyssa Ross" <hi@alyssa.is>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/6] vmTools/test: give pan build more memory
Date: Tue, 28 Dec 2021 14:21:46 +0000
Message-ID: <152458.patch.80b5b4917cfe@nixpkgs.nixlore.dev>
In-Reply-To: <152458@nixpkgs.nixlore.dev>
References: <152458@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/152458/commits/80b5b4917cfe353d1092c00a7f141b5ce244d7a2
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/build-support/vm/test.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/build-support/vm/test.nix b/pkgs/build-support/vm/test.nix
index 7e3402af1deb..886b319763e3 100644
--- a/pkgs/build-support/vm/test.nix
+++ b/pkgs/build-support/vm/test.nix
@@ -9,7 +9,7 @@ with vmTools;
 
   buildHelloInVM = runInLinuxVM hello;
 
-  buildPanInVM = runInLinuxVM pan;
+  buildPanInVM = runInLinuxVM (pan // { memSize = 2048; });
 
 
   testRPMImage = makeImageTestScript diskImages.fedora27x86_64;
