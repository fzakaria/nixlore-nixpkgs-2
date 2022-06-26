From: "Alyssa Ross" <hi@alyssa.is>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/9] nixosTests.virtualbox.host-usb-permissions: import sys
Date: Sun, 26 Jun 2022 18:38:25 +0000
Message-ID: <179235.patch.ecaa6f5c60db@nixpkgs.nixlore.dev>
In-Reply-To: <179235@nixpkgs.nixlore.dev>
References: <179235@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/179235/commits/ecaa6f5c60db3db0e0080df81663a8f2b1731a2a
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Otherwise, sys.stderr is not defined.

Fixes: db614e11d67 ("nixos/tests/test-driver: better control test env symbols")
---
 nixos/tests/virtualbox.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/nixos/tests/virtualbox.nix b/nixos/tests/virtualbox.nix
index 569f7589bc41..e9b228f07277 100644
--- a/nixos/tests/virtualbox.nix
+++ b/nixos/tests/virtualbox.nix
@@ -466,6 +466,8 @@ in mapAttrs (mkVBoxTest false vboxVMs) {
   '';
 
   host-usb-permissions = ''
+    import sys
+
     user_usb = remove_uuids(vbm("list usbhost"))
     print(user_usb, file=sys.stderr)
     root_usb = remove_uuids(machine.succeed("VBoxManage list usbhost"))
