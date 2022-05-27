From: "fleaz" <mail@felixbreidenstein.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/uptermd: Fix another racecondition
Date: Fri, 27 May 2022 18:28:41 +0000
Message-ID: <174988.patch.79f49d0a95c4@nixpkgs.nixlore.dev>
In-Reply-To: <174988@nixpkgs.nixlore.dev>
References: <174988@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/174988/commits/79f49d0a95c4c11cffd7d1000e06dfac991463fd
X-GitHub-Login: fleaz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

With pipefail we can catch exit '0' from grep which happens if the file
is empty
---
 nixos/tests/uptermd.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/tests/uptermd.nix b/nixos/tests/uptermd.nix
index d504ef064191..411779f8a972 100644
--- a/nixos/tests/uptermd.nix
+++ b/nixos/tests/uptermd.nix
@@ -55,7 +55,7 @@ in
     client2.execute("ssh-keygen -t ed25519 -N \"\" -f /root/.ssh/id_ed25519")
 
     # Grep the ssh connect command from the output of 'upterm host'
-    ssh_command = client1.succeed("grep 'SSH Session' /tmp/session-details | cut -d':' -f2-").strip()
+    ssh_command = client1.wait_until_succeeds("set -o pipefail; grep 'SSH Session' /tmp/session-details | cut -d':' -f2-").strip()
 
     # Connect with client2. Because we used '--force-command hostname' we should get "client1" as the output
     output = client2.succeed(ssh_command)
