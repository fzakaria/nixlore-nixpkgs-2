From: "Vincent Haupert" <vincent@yaxi.tech>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] nixos/udev: add "systemd" TAG to `/dev/kvm`
Date: Fri, 04 Aug 2023 12:31:14 +0000
Message-ID: <247107.patch.ddc1b5435cb8@nixpkgs.nixlore.dev>
In-Reply-To: <247107@nixpkgs.nixlore.dev>
References: <247107@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/247107/commits/ddc1b5435cb881c2e19b5a7100bb76c2c9932e14
X-GitHub-Login: veehaitch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Allows adding dependencies on `/dev/kvm` in systemd units, e.g.,
`After=dev-kvm.device`. See systemd.device(5) for details.
---
 nixos/modules/services/hardware/udev.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/services/hardware/udev.nix b/nixos/modules/services/hardware/udev.nix
index 56120094871c..1c82d763521f 100644
--- a/nixos/modules/services/hardware/udev.nix
+++ b/nixos/modules/services/hardware/udev.nix
@@ -30,7 +30,7 @@ let
 
   nixosRules = ''
     # Miscellaneous devices.
-    KERNEL=="kvm",                  MODE="0666"
+    KERNEL=="kvm", MODE="0666", TAG+="systemd"
 
     # Needed for gpm.
     SUBSYSTEM=="input", KERNEL=="mice", TAG+="systemd"
