From: "adisbladis" <adisbladis@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] podman: Prefer to build wrapper locally
Date: Sat, 13 Feb 2021 13:40:50 +0000
Message-ID: <113006.patch.9c9828260989@nixpkgs.nixlore.dev>
In-Reply-To: <113006@nixpkgs.nixlore.dev>
References: <113006@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113006/commits/9c9828260989fa4f3d1211a48f1db1e4d65dbf18
X-GitHub-Login: adisbladis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This build is basically just creating 2 symlinks and a wrapper script.
Downloading it from a cache is not efficient.
---
 pkgs/applications/virtualization/podman/wrapper.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/applications/virtualization/podman/wrapper.nix b/pkgs/applications/virtualization/podman/wrapper.nix
index 863888227b37..976ba6c67b36 100644
--- a/pkgs/applications/virtualization/podman/wrapper.nix
+++ b/pkgs/applications/virtualization/podman/wrapper.nix
@@ -31,6 +31,8 @@ in runCommand podman.name {
   name = "${podman.pname}-wrapper-${podman.version}";
   inherit (podman) pname version passthru;
 
+  preferLocalBuild = true;
+
   meta = builtins.removeAttrs podman.meta [ "outputsToInstall" ];
 
   outputs = [
