From: "Kiskae" <Kiskae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] linuxKernel.packages.linux_(4_14,4_19}_hardened: unbreak
Date: Tue, 13 Jun 2023 08:41:09 +0000
Message-ID: <237515.patch.92d8ea62ea9d@nixpkgs.nixlore.dev>
In-Reply-To: <237515@nixpkgs.nixlore.dev>
References: <237515@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/237515/commits/92d8ea62ea9dce4df9e5b43476b8bff49b358a88
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 7f330db6cc5d0074e8a7adaa62ba874f782eb9c6)
---
 pkgs/top-level/linux-kernels.nix | 5 +----
 1 file changed, 1 insertion(+), 4 deletions(-)

diff --git a/pkgs/top-level/linux-kernels.nix b/pkgs/top-level/linux-kernels.nix
index 8a6811d23c89..bf3432f3cc2d 100644
--- a/pkgs/top-level/linux-kernels.nix
+++ b/pkgs/top-level/linux-kernels.nix
@@ -46,10 +46,7 @@ let
           inherit sha256;
         };
         extraMeta = {
-          broken =
-            kernel.meta.broken ||
-            lib.versions.majorMinor version == "4.14" ||
-            (stdenv.isx86_64 && lib.versions.majorMinor version == "4.19");
+          broken = kernel.meta.broken;
         };
       };
       kernelPatches = kernel.kernelPatches ++ [
