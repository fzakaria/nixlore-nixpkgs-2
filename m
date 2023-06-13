From: "Kiskae" <Kiskae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] linuxPackages_5_4_hardened.kernel: unbreak
Date: Tue, 13 Jun 2023 08:41:08 +0000
Message-ID: <237515.patch.37213797733d@nixpkgs.nixlore.dev>
In-Reply-To: <237515@nixpkgs.nixlore.dev>
References: <237515@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/237515/commits/37213797733d005f8f02b9cae135cab50fd4bfcf
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit a65a9e313181d325bec9abf20149bcf1bfd07de4)
---
 pkgs/top-level/linux-kernels.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/top-level/linux-kernels.nix b/pkgs/top-level/linux-kernels.nix
index 40a8ff3020c5..8a6811d23c89 100644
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
