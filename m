From: "Clemens Fruhwirth" <clemens@endorphin.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libvirt: Add reasonable memory_backing_dir default for qemu.
Date: Fri, 27 Nov 2020 09:14:47 +0000
Message-ID: <105123.patch.6e48d4fa5001@nixpkgs.nixlore.dev>
In-Reply-To: <105123@nixpkgs.nixlore.dev>
References: <105123@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/105123/commits/6e48d4fa5001a768205018371910a32d8755a9d7
X-GitHub-Login: clefru
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

When VMs are run with "<memoryBacking><access mode='shared'/></memoryBacking>",
qemu creates a backing file to make memory accessible to the guest an
other host processes. Without specifying memory_backing_dir, the
backing file actually lands on disk inside /var/lib/libvirt, which
makes every memory access inside the guest and actual filesystem IO.

This commit provides a reasonable default inside qemuVerbatimConfig.
---
 nixos/modules/virtualisation/libvirtd.nix | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/nixos/modules/virtualisation/libvirtd.nix b/nixos/modules/virtualisation/libvirtd.nix
index 1d6a9457dde4..d16def8afcac 100644
--- a/nixos/modules/virtualisation/libvirtd.nix
+++ b/nixos/modules/virtualisation/libvirtd.nix
@@ -81,11 +81,12 @@ in {
       type = types.lines;
       default = ''
         namespaces = []
+        memory_backing_dir = "/dev/shm"
       '';
       description = ''
         Contents written to the qemu configuration file, qemu.conf.
-        Make sure to include a proper namespace configuration when
-        supplying custom configuration.
+        Make sure to include a proper namespace and memory_backing_dir 
+        configuration when supplying custom configuration.
       '';
     };
 
