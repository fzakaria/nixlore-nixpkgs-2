From: "Ilan Joselevich" <personal@ilanjoselevich.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/twingate: improve test
Date: Sat, 22 Jul 2023 22:25:11 +0000
Message-ID: <244923.patch.e29e8a71c841@nixpkgs.nixlore.dev>
In-Reply-To: <244923@nixpkgs.nixlore.dev>
References: <244923@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/244923/commits/e29e8a71c8415866de2762573aacb6c7ed589518
X-GitHub-Login: Kranzes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/tests/twingate.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/nixos/tests/twingate.nix b/nixos/tests/twingate.nix
index 8c7161b6fae5..f8bede09d9f2 100644
--- a/nixos/tests/twingate.nix
+++ b/nixos/tests/twingate.nix
@@ -6,5 +6,9 @@
   testScript = { nodes, ... }: ''
     machine.wait_for_unit("twingate.service")
     machine.succeed("twingate --version | grep '${nodes.machine.services.twingate.package.version}' >&2")
+    machine.succeed("twingate config log-level 'debug'")
+    machine.systemctl("restart twingate.service")
+    machine.succeed("grep 'debug' /etc/twingate/log_level.conf >&2")
+    machine.succeed("twingate config log-level | grep 'debug' >&2")
   '';
 }
