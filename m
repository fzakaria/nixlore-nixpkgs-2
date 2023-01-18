From: "piousdeer" <31318219+piousdeer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/nvidia: add Dynamic Boost support
Date: Wed, 18 Jan 2023 00:17:34 +0000
Message-ID: <211300.patch.8b493e8cfe3a@nixpkgs.nixlore.dev>
In-Reply-To: <211300@nixpkgs.nixlore.dev>
References: <211300@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/211300/commits/8b493e8cfe3a9c565a9eab9235578cdf13742cc8
X-GitHub-Login: piousdeer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../from_md/release-notes/rl-2305.section.xml |  7 ++++
 .../manual/release-notes/rl-2305.section.md   |  2 +
 nixos/modules/hardware/video/nvidia.nix       | 38 ++++++++++++++++++-
 pkgs/os-specific/linux/nvidia-x11/builder.sh  |  6 ++-
 pkgs/os-specific/linux/nvidia-x11/generic.nix |  1 +
 5 files changed, 51 insertions(+), 3 deletions(-)

diff --git a/nixos/doc/manual/from_md/release-notes/rl-2305.section.xml b/nixos/doc/manual/from_md/release-notes/rl-2305.section.xml
index 65c91291d3a9..73fa5f4a2288 100644
--- a/nixos/doc/manual/from_md/release-notes/rl-2305.section.xml
+++ b/nixos/doc/manual/from_md/release-notes/rl-2305.section.xml
@@ -26,6 +26,13 @@
           <literal>test</literal> commands.
         </para>
       </listitem>
+      <listitem>
+        <para>
+          NVIDIA’s Dynamic Boost can now be enabled to improve
+          performance on supported laptops with
+          <literal>hardware.nvidia.dynamicBoost.enable</literal>.
+        </para>
+      </listitem>
     </itemizedlist>
   </section>
   <section xml:id="sec-release-23.05-new-services">
diff --git a/nixos/doc/manual/release-notes/rl-2305.section.md b/nixos/doc/manual/release-notes/rl-2305.section.md
index 51d1d5e75c10..cf2b0c426b1b 100644
--- a/nixos/doc/manual/release-notes/rl-2305.section.md
+++ b/nixos/doc/manual/release-notes/rl-2305.section.md
@@ -12,6 +12,8 @@ In addition to numerous new and upgraded packages, this release has the followin
 
 - `nixos-rebuild` now supports an extra `--specialisation` option that can be used to change specialisation for `switch` and `test` commands.
 
+- NVIDIA's Dynamic Boost can now be enabled to improve performance on supported laptops with `hardware.nvidia.dynamicBoost.enable`.
+
 ## New Services {#sec-release-23.05-new-services}
 
 <!-- To avoid merge conflicts, consider adding your item at an arbitrary place in the list instead. -->
diff --git a/nixos/modules/hardware/video/nvidia.nix b/nixos/modules/hardware/video/nvidia.nix
index cee230ac41cb..6d063252842d 100644
--- a/nixos/modules/hardware/video/nvidia.nix
+++ b/nixos/modules/hardware/video/nvidia.nix
@@ -51,7 +51,17 @@ in
       default = false;
       description = lib.mdDoc ''
         Experimental power management of PRIME offload. For more information, see
-        the NVIDIA docs, chapter 22. PCI-Express runtime power management.
+        the NVIDIA docs, on Chapter 22. PCI-Express Runtime D3 (RTD3) Power Management.
+      '';
+    };
+
+    hardware.nvidia.dynamicBoost.enable = mkOption {
+      type = types.bool;
+      default = false;
+      description = lib.mdDoc ''
+        Dynamic Boost balances power between the CPU and the GPU for improved
+        performance on supported laptops using the nvidia-powerd daemon. For more
+        information, see the NVIDIA docs, on Chapter 23. Dynamic Boost on Linux.
       '';
     };
 
@@ -158,7 +168,7 @@ in
       default = false;
       type = types.bool;
       description = lib.mdDoc ''
-        Update for NVIDA GPU headless mode, i.e. nvidia-persistenced. It ensures all
+        Update for NVIDIA GPU headless mode, i.e. nvidia-persistenced. It ensures all
         GPUs stay awake even during headless mode.
       '';
     };
@@ -237,6 +247,11 @@ in
         message = "Required files for driver based power management only exist on versions >= 430.09.";
       }
 
+      {
+        assertion = cfg.dynamicBoost.enable -> versionAtLeast nvidia_x11.version "510.47.03";
+        message = "NVIDIA's Dynamic Boost feature only exists on versions >= 510.47.03.";
+      }
+
       {
         assertion = cfg.open -> (cfg.package ? open && cfg.package ? firmware);
         message = "This version of NVIDIA driver does not provide a corresponding opensource kernel driver";
@@ -365,8 +380,27 @@ in
             ExecStopPost = "${pkgs.coreutils}/bin/rm -rf /var/run/nvidia-persistenced";
           };
         };
+      }
+      // optionalAttrs cfg.dynamicBoost.enable {
+        "nvidia-powerd" = mkIf cfg.dynamicBoost.enable {
+          description = "nvidia-powerd service";
+          path = with pkgs; [
+            util-linux # nvidia-powerd wants lscpu
+          ];
+          wantedBy = [ "multi-user.target" ];
+          serviceConfig = {
+            Type = "dbus";
+            BusName = "nvidia.powerd.server";
+            ExecStart = "${nvidia_x11.bin}/bin/nvidia-powerd";
+          };
+        };
       };
 
+    services.dbus = mkIf cfg.dynamicBoost.enable {
+      enable = true;
+      packages = [ nvidia_x11.bin ];
+    };
+
     systemd.tmpfiles.rules = optional config.virtualisation.docker.enableNvidia
         "L+ /run/nvidia-docker/bin - - - - ${nvidia_x11.bin}/origBin"
       ++ optional (nvidia_x11.persistenced != null && config.virtualisation.docker.enableNvidia)
diff --git a/pkgs/os-specific/linux/nvidia-x11/builder.sh b/pkgs/os-specific/linux/nvidia-x11/builder.sh
index 1cf1400f996b..5d92112fff23 100755
--- a/pkgs/os-specific/linux/nvidia-x11/builder.sh
+++ b/pkgs/os-specific/linux/nvidia-x11/builder.sh
@@ -190,9 +190,13 @@ installPhase() {
         mkdir -p $bin/share/man/man1
         cp -p *.1.gz $bin/share/man/man1
         rm -f $bin/share/man/man1/{nvidia-xconfig,nvidia-settings,nvidia-persistenced}.1.gz
+        if [ -e "nvidia-dbus.conf" ]; then
+            mkdir -p $bin/share/dbus-1/system.d
+            cp nvidia-dbus.conf $bin/share/dbus-1/system.d
+        fi
 
         # Install the programs.
-        for i in nvidia-cuda-mps-control nvidia-cuda-mps-server nvidia-smi nvidia-debugdump; do
+        for i in nvidia-cuda-mps-control nvidia-cuda-mps-server nvidia-smi nvidia-debugdump nvidia-powerd; do
             if [ -e "$i" ]; then
                 install -Dm755 $i $bin/bin/$i
                 # unmodified binary backup for mounting in containers
diff --git a/pkgs/os-specific/linux/nvidia-x11/generic.nix b/pkgs/os-specific/linux/nvidia-x11/generic.nix
index 74addc6c5010..bcc6881e716a 100644
--- a/pkgs/os-specific/linux/nvidia-x11/generic.nix
+++ b/pkgs/os-specific/linux/nvidia-x11/generic.nix
@@ -47,6 +47,7 @@ let
     libdrm xorg.libXext xorg.libX11
     xorg.libXv xorg.libXrandr xorg.libxcb zlib stdenv.cc.cc
     wayland mesa libGL
+    dbus # for nvidia-powerd
   ]);
 
   self = stdenv.mkDerivation {
