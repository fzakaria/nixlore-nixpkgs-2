From: "RPGHank" <65845988+RPGHank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/doc/manual: correct gpu acceleration opencl configs
Date: Fri, 30 Apr 2021 12:30:30 +0000
Message-ID: <121265.patch.3b1b429c9b54@nixpkgs.nixlore.dev>
In-Reply-To: <121265@nixpkgs.nixlore.dev>
References: <121265@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121265/commits/3b1b429c9b540abe7a834d29a847f57cad02cfe5
X-GitHub-Login: RPGHank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The current configurations given for AMD and Intel OpenCL GPU acceleration in the NixOS manual fail to build as rocm-opencl-icd and intel-compute-runtime are not defined as packages
---
 nixos/doc/manual/configuration/gpu-accel.xml | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/nixos/doc/manual/configuration/gpu-accel.xml b/nixos/doc/manual/configuration/gpu-accel.xml
index 3695a5ff445a..f0365bb0709f 100644
--- a/nixos/doc/manual/configuration/gpu-accel.xml
+++ b/nixos/doc/manual/configuration/gpu-accel.xml
@@ -73,7 +73,7 @@ Platform Vendor      Advanced Micro Devices, Inc.</screen>
        support:
 
        <programlisting><xref linkend="opt-hardware.opengl.extraPackages"/> = [
-         rocm-opencl-icd
+         pkgs.rocm-opencl-icd
        ];</programlisting>
       </para>
     </section>
@@ -101,7 +101,7 @@ Platform Vendor      Advanced Micro Devices, Inc.</screen>
        configuration can be used:
 
       <programlisting><xref linkend="opt-hardware.opengl.extraPackages"/> = [
-        intel-compute-runtime
+        pkgs.intel-compute-runtime
       ];</programlisting>
 
       </para>
