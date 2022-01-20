From: "David Houston" <houstdav000@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] nixos/quorum: Patch test to not run indefinitely
Date: Thu, 20 Jan 2022 16:42:42 +0000
Message-ID: <155904.patch.1bbd4180131d@nixpkgs.nixlore.dev>
In-Reply-To: <155904@nixpkgs.nixlore.dev>
References: <155904@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/155904/commits/1bbd4180131dbb45c59c441c14ce596a9037e0a0
X-GitHub-Login: cyntheticfox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As written, the nixos/quorum module will simply run forever, and has
been timing out in Hydra. Implement a fix for such by changing the final
statement from a wait_until_succeeds to simply succeed, forcing the test
to succeed or fail instead of run indefinitely.
---
 nixos/tests/quorum.nix | 4 +---
 1 file changed, 1 insertion(+), 3 deletions(-)

diff --git a/nixos/tests/quorum.nix b/nixos/tests/quorum.nix
index 498b55ace7af..ed659f54bf48 100644
--- a/nixos/tests/quorum.nix
+++ b/nixos/tests/quorum.nix
@@ -72,8 +72,6 @@ import ./make-test-python.nix ({ pkgs, ... }: {
     machine.wait_until_succeeds("systemctl restart quorum")
     machine.wait_for_unit("quorum.service")
     machine.sleep(15)
-    machine.wait_until_succeeds(
-        'geth attach /var/lib/quorum/geth.ipc --exec "eth.accounts" | grep 0x9377bc3936de934c497e22917b81aa8774ac3bb0'
-    )
+    machine.succeed('geth attach /var/lib/quorum/geth.ipc --exec "eth.accounts" | grep 0x9377bc3936de934c497e22917b81aa8774ac3bb0')
   '';
 })
