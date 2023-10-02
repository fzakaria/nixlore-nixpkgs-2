From: "Jade Lovelace" <software@lfcode.ca>
To: nixpkgs@nixlore.dev
Subject: [PATCH 02/41] nixos/tests: fix qemu-vm-restrictnetwork under network-online dep fix
Date: Mon, 02 Oct 2023 21:57:10 +0000
Message-ID: <258680.patch.8169ded7a3b7@nixpkgs.nixlore.dev>
In-Reply-To: <258680@nixpkgs.nixlore.dev>
References: <258680@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/258680/commits/8169ded7a3b730495f9c63d7830aa6fa4b982ee3
X-GitHub-Login: lf-
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/tests/qemu-vm-restrictnetwork.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/nixos/tests/qemu-vm-restrictnetwork.nix b/nixos/tests/qemu-vm-restrictnetwork.nix
index 49a105ef1076..49aefcc099bd 100644
--- a/nixos/tests/qemu-vm-restrictnetwork.nix
+++ b/nixos/tests/qemu-vm-restrictnetwork.nix
@@ -21,6 +21,8 @@ import ./make-test-python.nix ({
 
     else:
       start_all()
+      unrestricted.systemctl("start network-online.target")
+      restricted.systemctl("start network-online.target")
       unrestricted.wait_for_unit("network-online.target")
       restricted.wait_for_unit("network-online.target")
 
