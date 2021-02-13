From: "zowoq" <59103226+zowoq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] buildah: remove unconfigured runtime warnings
Date: Sat, 13 Feb 2021 21:24:20 +0000
Message-ID: <113044.patch.c4c5b8d4e26c@nixpkgs.nixlore.dev>
In-Reply-To: <113044@nixpkgs.nixlore.dev>
References: <113044@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113044/commits/c4c5b8d4e26c1189f716be3f59e65421f9436ba9
X-GitHub-Login: zowoq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Same as 304617494bc2066bae25e7ca221e638f81b28e5a
---
 pkgs/development/tools/buildah/default.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/development/tools/buildah/default.nix b/pkgs/development/tools/buildah/default.nix
index 68c1e9451917..c25d66ddaafa 100644
--- a/pkgs/development/tools/buildah/default.nix
+++ b/pkgs/development/tools/buildah/default.nix
@@ -25,6 +25,10 @@ buildGoModule rec {
 
   outputs = [ "out" "man" ];
 
+  patches = [
+    ../../../applications/virtualization/podman/remove-unconfigured-runtime-warn.patch
+  ];
+
   vendorSha256 = null;
 
   doCheck = false;
