From: "Ben Ford" <ben.fordnz@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 058/100] Add a note about rcu_sched problems
Date: Sat, 20 Jun 2020 11:11:34 +0000
Message-ID: <91160.patch.212a5a7d7ca7@nixpkgs.nixlore.dev>
In-Reply-To: <91160@nixpkgs.nixlore.dev>
References: <91160@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/91160/commits/212a5a7d7ca7717a573f6404c0a2d2faaaf2a6d3
X-GitHub-Login: Profpatsch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

How I fixed my XPS15 after it being dead for two months
---
 dell/xps/15-9550/README.wiki | 14 ++++++++++++++
 1 file changed, 14 insertions(+)

diff --git a/dell/xps/15-9550/README.wiki b/dell/xps/15-9550/README.wiki
index d67395587a96..a4adf68e98b7 100644
--- a/dell/xps/15-9550/README.wiki
+++ b/dell/xps/15-9550/README.wiki
@@ -36,3 +36,17 @@ These settings are needed both for booting the final install, and installer itse
 * ''Update BIOS.'' According to Reddit, this helps with battery life.
 
 * ''Update Intel's Thunderbolt firmware.'' Without this, the Thunderbolt port will only work as power source, and not transfer data.
+
+=== Troubleshooting ===
+
+==== rcu_sched freezing problems ====
+
+After a recent update my machine became unstable. X couldn't start and even running `lspci` would lock the machine. I'm not sure what the root cause was, but I found the fix here: https://wiki.archlinux.org/index.php/Dell_XPS_15_9560#Troubleshooting
+
+TL;DR I added this line:
+
+```
+boot.kernelParams = [ "acpi_rev_override=1" "pcie_aspm=off" "nouveau.modeset=0" ];
+```
+
+
