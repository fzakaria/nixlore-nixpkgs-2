From: "Anthony Roussel" <anthony@roussel.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] nvtop: add passthru.tests.version
Date: Wed, 16 Nov 2022 21:34:03 +0000
Message-ID: <201557.patch.05dd7ec2a3d0@nixpkgs.nixlore.dev>
In-Reply-To: <201557@nixpkgs.nixlore.dev>
References: <201557@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/201557/commits/05dd7ec2a3d02244d35a4d20786db121dd2a2556
X-GitHub-Login: anthonyroussel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/system/nvtop/default.nix | 10 ++++++++++
 1 file changed, 10 insertions(+)

diff --git a/pkgs/tools/system/nvtop/default.nix b/pkgs/tools/system/nvtop/default.nix
index 053437dc3e95..41f84c2a7d6b 100644
--- a/pkgs/tools/system/nvtop/default.nix
+++ b/pkgs/tools/system/nvtop/default.nix
@@ -6,6 +6,8 @@
 , cudatoolkit
 , libdrm
 , ncurses
+, nvtop
+, testers
 , addOpenGLRunpath
 , amd ? true
 , nvidia ? true
@@ -54,6 +56,14 @@ stdenv.mkDerivation rec {
 
   doCheck = true;
 
+  passthru = {
+    tests.version = testers.testVersion {
+      inherit version;
+      package = nvtop;
+      command = "nvtop --version";
+    };
+  };
+
   meta = with lib; {
     description = "A (h)top like task monitor for AMD, Intel and NVIDIA GPUs";
     longDescription = ''
