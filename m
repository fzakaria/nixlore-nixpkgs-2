From: "Raito Bezarius" <masterancpp@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] nixosTests.kexec: do not use module argument `config`
Date: Sat, 17 Jun 2023 12:52:41 +0000
Message-ID: <238257.patch.d32665a77c1e@nixpkgs.nixlore.dev>
In-Reply-To: <238257@nixpkgs.nixlore.dev>
References: <238257@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/238257/commits/d32665a77c1ede843ef4bb088a13f4d1250b71f5
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It is deprecated now.

(cherry picked from commit 627a8838fa728e0f2bbe1c9fbe9b19e49e9cefc9)
---
 nixos/tests/kexec.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/tests/kexec.nix b/nixos/tests/kexec.nix
index 5c0f0b60c853..4d1be497b8ba 100644
--- a/nixos/tests/kexec.nix
+++ b/nixos/tests/kexec.nix
@@ -37,7 +37,7 @@ import ./make-test-python.nix ({ pkgs, lib, ... }: {
     # Kexec node1 to the toplevel of node2 via the kexec-boot script
     node1.succeed('touch /run/foo')
     node1.fail('hello')
-    node1.execute('${nodes.node2.config.system.build.kexecTree}/kexec-boot', check_output=False)
+    node1.execute('${nodes.node2.system.build.kexecTree}/kexec-boot', check_output=False)
     node1.connected = False
     node1.connect()
     node1.wait_for_unit("multi-user.target")
