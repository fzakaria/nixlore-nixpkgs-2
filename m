From: "Alyssa Ross" <hi@alyssa.is>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] linux_4_19_hardened: mark broken on x86_64
Date: Sun, 19 Mar 2023 15:56:19 +0000
Message-ID: <222035.patch.6b30469f650a@nixpkgs.nixlore.dev>
In-Reply-To: <222035@nixpkgs.nixlore.dev>
References: <222035@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/222035/commits/6b30469f650ab731539d8b9731d9dfbc40086184
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

According to Hydra, this hasn't built for almost a year.
---
 pkgs/top-level/linux-kernels.nix | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/pkgs/top-level/linux-kernels.nix b/pkgs/top-level/linux-kernels.nix
index 14767d88c1f3..4e4a728dddf5 100644
--- a/pkgs/top-level/linux-kernels.nix
+++ b/pkgs/top-level/linux-kernels.nix
@@ -46,7 +46,9 @@ let
           inherit sha256;
         };
         extraMeta = {
-          broken = kernel.meta.broken || (stdenv.isx86_64 && lib.versions.majorMinor version == "5.4");
+          broken = kernel.meta.broken || (stdenv.isx86_64 &&
+                                          lib.versionAtLeast version "4.19" &&
+                                          lib.versionOlder version "5.5");
         };
       };
       kernelPatches = kernel.kernelPatches ++ [
