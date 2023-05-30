From: "Kiskae" <Kiskae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] linuxPackages_5_4_hardened.kernel: unbreak
Date: Tue, 30 May 2023 16:43:02 +0000
Message-ID: <235027.patch.a65a9e313181@nixpkgs.nixlore.dev>
In-Reply-To: <235027@nixpkgs.nixlore.dev>
References: <235027@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/235027/commits/a65a9e313181d325bec9abf20149bcf1bfd07de4
X-GitHub-Login: Kiskae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/linux-kernels.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/top-level/linux-kernels.nix b/pkgs/top-level/linux-kernels.nix
index a602c2447fb3..7a45fc7eff68 100644
--- a/pkgs/top-level/linux-kernels.nix
+++ b/pkgs/top-level/linux-kernels.nix
@@ -49,7 +49,7 @@ let
           broken =
             kernel.meta.broken ||
             lib.versions.majorMinor version == "4.14" ||
-            (stdenv.isx86_64 && lib.versionAtLeast version "4.19" && lib.versionOlder version "5.5");
+            (stdenv.isx86_64 && lib.versions.majorMinor version == "4.19");
         };
       };
       kernelPatches = kernel.kernelPatches ++ [
