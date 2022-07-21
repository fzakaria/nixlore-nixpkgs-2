From: "Philippe Schaaf" <philippe.schaaf@secunet.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] add hub mode comment
Date: Thu, 21 Jul 2022 09:53:43 +0000
Message-ID: <182324.patch.5ae6580474d0@nixpkgs.nixlore.dev>
In-Reply-To: <182324@nixpkgs.nixlore.dev>
References: <182324@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/182324/commits/5ae6580474d0c0eba6441ca554d5a81e120a73a4
X-GitHub-Login: snpschaaf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Philippe Schaaf <philippe.schaaf@secunet.com>
---
 nixos/lib/test-driver/test_driver/vlan.py | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/nixos/lib/test-driver/test_driver/vlan.py b/nixos/lib/test-driver/test_driver/vlan.py
index 4d4debedc407..f2a7f250d1d2 100644
--- a/nixos/lib/test-driver/test_driver/vlan.py
+++ b/nixos/lib/test-driver/test_driver/vlan.py
@@ -32,6 +32,10 @@ class VLan:
         rootlog.info("start vlan")
         pty_master, pty_slave = pty.openpty()
 
+        # The --hub is required for the scenario determined by
+        # nixos/tests/networking.nix vlan-ping.
+        # VLAN Tagged traffic (802.1Q) seams to be blocked if a vde_switch is
+        # used without the hub mode (flood packets to all ports).
         self.process = subprocess.Popen(
             ["vde_switch", "-s", self.socket_dir, "--dirmode", "0700", "--hub"],
             stdin=pty_slave,
