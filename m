From: "Las Safin" <me@las.rs>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] v4l2loopback: Add bin output with utils
Date: Mon, 16 Aug 2021 11:36:36 +0000
Message-ID: <134311.patch.d72d1fe1e53b@nixpkgs.nixlore.dev>
In-Reply-To: <134311@nixpkgs.nixlore.dev>
References: <134311@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/134311/commits/d72d1fe1e53b1a6879093091e7039ba980cbc8da
X-GitHub-Login: L-as
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/os-specific/linux/v4l2loopback/default.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/pkgs/os-specific/linux/v4l2loopback/default.nix b/pkgs/os-specific/linux/v4l2loopback/default.nix
index 53f37e805fa7..539c7b7c1e61 100644
--- a/pkgs/os-specific/linux/v4l2loopback/default.nix
+++ b/pkgs/os-specific/linux/v4l2loopback/default.nix
@@ -23,6 +23,12 @@ stdenv.mkDerivation rec {
 
   buildInputs = [ kmod ];
 
+  postInstall = ''
+    make install-utils PREFIX=$bin
+  '';
+
+  outputs = [ "out" "bin" ];
+
   makeFlags = [
     "KERNELRELEASE=${kernel.modDirVersion}"
     "KERNEL_DIR=${kernel.dev}/lib/modules/${kernel.modDirVersion}/build"
