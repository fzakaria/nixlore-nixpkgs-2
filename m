From: "Moritz Schaefer" <mail@moritzs.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libnvidia-container: bugfix binary visibility
Date: Wed, 04 Aug 2021 12:11:12 +0000
Message-ID: <132655.patch.903591e10e23@nixpkgs.nixlore.dev>
In-Reply-To: <132655@nixpkgs.nixlore.dev>
References: <132655@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/132655/commits/903591e10e236e0eb921a240e3f0da78f4be1371
X-GitHub-Login: moritzschaefer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

When using nvidia-docker while running your X-server on intel (internal GPU), nvidia binaries are not propagated in /run/nvida-docker/bin (note: when X-server runs on nvidia, they are linked to /run/nvida-docker/bin from the nix-store (see code)).
This PR works around this issue, by linking the binaries into docker not via the /run/nvidia-docker path, but via the nix-store directly.
---
 .../virtualization/libnvidia-container/default.nix            | 2 ++
 pkgs/top-level/all-packages.nix                               | 4 +++-
 2 files changed, 5 insertions(+), 1 deletion(-)

diff --git a/pkgs/applications/virtualization/libnvidia-container/default.nix b/pkgs/applications/virtualization/libnvidia-container/default.nix
index c74416ac33ba..af119b14d430 100644
--- a/pkgs/applications/virtualization/libnvidia-container/default.nix
+++ b/pkgs/applications/virtualization/libnvidia-container/default.nix
@@ -8,6 +8,7 @@
 , libseccomp
 , rpcsvc-proto
 , libtirpc
+, nvidia_x11
 , makeWrapper
 , substituteAll
 , go
@@ -75,6 +76,7 @@ stdenv.mkDerivation rec {
       -e 's#all: shared static tools#all: shared tools#g' \
       -e '/$(INSTALL) -m 644 $(LIB_STATIC) $(DESTDIR)$(libdir)/d' \
       -e '/$(INSTALL) -m 755 $(libdir)\/$(LIBGO_SHARED) $(DESTDIR)$(libdir)/d'
+    sed -i "s#/run/nvidia-docker/bin:/run/nvidia-docker/extras/bin#${nvidia_x11.bin}/origBin#" src/nvc_info.c
   '';
 
   enableParallelBuilding = true;
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 5edbe939e1b3..d652af710abd 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -19828,7 +19828,9 @@ with pkgs;
     in symlinkJoin {
       inherit name;
       paths = [
-        (callPackage ../applications/virtualization/libnvidia-container { })
+        (callPackage ../applications/virtualization/libnvidia-container {
+          inherit (linuxPackages) nvidia_x11;
+        })
         nvidia-container-runtime
         (callPackage ../applications/virtualization/nvidia-container-toolkit {
           inherit nvidia-container-runtime;
