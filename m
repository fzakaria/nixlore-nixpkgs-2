From: "May" <may@theghostsip.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] set `meta.buildDocsInSandbox = false`
Date: Wed, 06 Sep 2023 08:43:21 +0000
Message-ID: <253595.patch.f6e399aec076@nixpkgs.nixlore.dev>
In-Reply-To: <253595@nixpkgs.nixlore.dev>
References: <253595@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/253595/commits/f6e399aec07614257bbbbe45d6abf75a2a579dae
X-GitHub-Login: marrobHD
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

required because description depends on restricted module argument pkgs
---
 nixos/modules/services/hardware/auto-cpufreq.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/nixos/modules/services/hardware/auto-cpufreq.nix b/nixos/modules/services/hardware/auto-cpufreq.nix
index 6243b322c737..cf27bdd8b6eb 100644
--- a/nixos/modules/services/hardware/auto-cpufreq.nix
+++ b/nixos/modules/services/hardware/auto-cpufreq.nix
@@ -42,4 +42,7 @@ in {
       };
     };
   };
+
+  # uses attributes of the linked package
+  meta.buildDocsInSandbox = false;
 }
