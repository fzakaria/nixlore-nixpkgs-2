From: =?utf-8?q?Tomek_Ma=C5=84ko?= <tomek.manko@railgun-solutions.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] docker: add a patch to fix Docker buildkit when using ZFS graph driver.
Date: Fri, 29 Apr 2022 11:56:50 +0000
Message-ID: <170900.patch.0d184240b1d3@nixpkgs.nixlore.dev>
In-Reply-To: <170900@nixpkgs.nixlore.dev>
References: <170900@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/170900/commits/0d184240b1d34b62c1d1dc740335987d6afd3f7e
X-GitHub-Login: blitz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The patch incorporates changes merged into the upstream in this PR:
https://github.com/moby/moby/pull/43136

(cherry picked from commit 3d25f046b39158959e64444da2483ea2b30aad3b)
---
 pkgs/applications/virtualization/docker/default.nix | 12 +++++++++++-
 1 file changed, 11 insertions(+), 1 deletion(-)

diff --git a/pkgs/applications/virtualization/docker/default.nix b/pkgs/applications/virtualization/docker/default.nix
index dadebbd5fc40..1e1b37828f85 100644
--- a/pkgs/applications/virtualization/docker/default.nix
+++ b/pkgs/applications/virtualization/docker/default.nix
@@ -10,7 +10,7 @@ rec {
       , containerdRev, containerdSha256
       , tiniRev, tiniSha256, buildxSupport ? true, composeSupport ? true
       # package dependencies
-      , stdenv, fetchFromGitHub, buildGoPackage
+      , stdenv, fetchFromGitHub, fetchpatch, buildGoPackage
       , makeWrapper, installShellFiles, pkg-config, glibc
       , go-md2man, go, containerd, runc, docker-proxy, tini, libtool
       , sqlite, iproute2, lvm2, systemd, docker-buildx, docker-compose_2
@@ -77,6 +77,16 @@ rec {
 
       extraPath = optionals (stdenv.isLinux) (makeBinPath [ iproute2 iptables e2fsprogs xz xfsprogs procps util-linux git ]);
 
+      patches = [
+        # This patch incorporates code from a PR fixing using buildkit with the ZFS graph driver.
+        # It could be removed when a version incorporating this patch is released.
+        (fetchpatch {
+          name = "buildkit-zfs.patch";
+          url = "https://github.com/moby/moby/pull/43136.patch";
+          sha256 = "1WZfpVnnqFwLMYqaHLploOodls0gHF8OCp7MrM26iX8=";
+        })
+      ];
+
       postPatch = ''
         patchShebangs hack/make.sh hack/make/
       '';
