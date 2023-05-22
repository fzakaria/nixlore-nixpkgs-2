From: "Graham Dennis" <gdennis@anduril.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nixos/qemu-vm: quoted string reformat
Date: Mon, 22 May 2023 05:01:07 +0000
Message-ID: <233350.patch.8e58daad0227@nixpkgs.nixlore.dev>
In-Reply-To: <233350@nixpkgs.nixlore.dev>
References: <233350@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/233350/commits/8e58daad0227de3886bd073e09e47b0308b53e15
X-GitHub-Login: GrahamDennis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/lib/testing/network.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/lib/testing/network.nix b/nixos/lib/testing/network.nix
index 1ba8e3474ea3..1edc9e276530 100644
--- a/nixos/lib/testing/network.nix
+++ b/nixos/lib/testing/network.nix
@@ -43,7 +43,7 @@ let
         qemu-common.qemuNICFlags snd fst.vlan config.virtualisation.test.nodeNumber));
       udevRules = forEach interfacesNumbered ({ fst, snd }:
         # MAC Addresses for QEMU network devices are lowercase, and udev string comparison is case-sensitive.
-        "SUBSYSTEM==\"net\",ACTION==\"add\",ATTR{address}==\"${toLower(qemu-common.qemuNicMac fst.vlan config.virtualisation.test.nodeNumber)}\",NAME=\"${fst.name}\"");
+        ''SUBSYSTEM=="net",ACTION=="add",ATTR{address}=="${toLower(qemu-common.qemuNicMac fst.vlan config.virtualisation.test.nodeNumber)}",NAME="${fst.name}"'');
 
       networkConfig =
         {
