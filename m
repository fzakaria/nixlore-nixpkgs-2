From: "Yegor Timoshenko" <yegortimoshenko@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 006/100] common/pc/laptop: disable cpuFreqGovernor
Date: Sat, 20 Jun 2020 11:10:42 +0000
Message-ID: <91160.patch.f9a1ac62972d@nixpkgs.nixlore.dev>
In-Reply-To: <91160@nixpkgs.nixlore.dev>
References: <91160@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/91160/commits/f9a1ac62972dc755c70a8cf2c8b28989d6832369
X-GitHub-Login: Profpatsch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 common/pc/laptop/default.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/common/pc/laptop/default.nix b/common/pc/laptop/default.nix
index 305c160e2094..5da1e60a449f 100644
--- a/common/pc/laptop/default.nix
+++ b/common/pc/laptop/default.nix
@@ -7,5 +7,10 @@
     "vm.laptop_mode" = lib.mkDefault 5;
   };
 
+  # TODO: fix in NixOS/nixpkgs
+  # Disable governor set in hardware-configuration.nix,
+  # required when services.tlp.enable is true:
+  powerManagement.cpuFreqGovernor = lib.mkForce null;
+
   services.tlp.enable = lib.mkDefault true;
 }
