From: =?utf-8?q?Janne_He=C3=9F?= <janne@hess.ooo>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/grub: Show more info in the generation chooser
Date: Tue, 25 Jan 2022 19:31:42 +0000
Message-ID: <156752.patch.58007796fbcc@nixpkgs.nixlore.dev>
In-Reply-To: <156752@nixpkgs.nixlore.dev>
References: <156752@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/156752/commits/58007796fbcca26ccbc5e26f6ac121bc554057b3
X-GitHub-Login: dasJ
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Similar to systemd-boot, show more info in the generation chooser.

Current display:
`NixOS - Configuration 1116 (2022-01-25 - 21.11)`

Display after mergin this PR:
`NixOS 21.11 - generation 1116, kernel 5.10.93-hetzner, built 2022-01-25`
---
 .../system/boot/loader/grub/install-grub.pl     | 17 ++++++++++++-----
 1 file changed, 12 insertions(+), 5 deletions(-)

diff --git a/nixos/modules/system/boot/loader/grub/install-grub.pl b/nixos/modules/system/boot/loader/grub/install-grub.pl
index 0c93b288fc65..7b732f62d7ad 100644
--- a/nixos/modules/system/boot/loader/grub/install-grub.pl
+++ b/nixos/modules/system/boot/loader/grub/install-grub.pl
@@ -562,11 +562,18 @@ sub addProfile {
             next;
         }
         my $date = strftime("%F", localtime(lstat($link)->mtime));
-        my $version =
-            -e "$link/nixos-version"
-            ? readFile("$link/nixos-version")
-            : basename((glob(dirname(Cwd::abs_path("$link/kernel")) . "/lib/modules/*"))[0]);
-        addEntry("NixOS - Configuration " . nrFromGen($link) . " ($date - $version)", $link);
+        my $nixos_version = readFile("$link/nixos-version");
+        # Figure out the kernel version
+        my $kernel_dir = dirname(Cwd::abs_path("$link/kernel"));
+        my @module_dirs = glob("$kernel_dir/lib/modules/*");
+        my $kernel_version = "unknown";
+        if (scalar @module_dirs > 0) {
+            $kernel_version = basename($module_dirs[0]);
+        } elsif ($kernel_dir =~ /.*-linux-(.*$)/msx) {
+            $kernel_version = $1;
+        }
+
+        addEntry("NixOS $nixos_version - generation " . nrFromGen($link) . ", kernel $kernel_version, added $date", $link);
     }
 
     $conf .= "}\n" if $grubVersion == 2;
