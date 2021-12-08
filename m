From: "Matt Christ" <matt@christ.systems>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] brscan5: fix nixos test
Date: Wed, 08 Dec 2021 15:11:22 +0000
Message-ID: <149647.patch.f0e97ca6841b@nixpkgs.nixlore.dev>
In-Reply-To: <149647@nixpkgs.nixlore.dev>
References: <149647@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/149647/commits/f0e97ca6841b91f053db85246f785524685a9aa8
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

import 're' so we can do regex stuff in this test

(cherry picked from commit 7b1d8bd18273ba25564a52a2b144ddf41f226ec3)
---
 nixos/tests/brscan5.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/nixos/tests/brscan5.nix b/nixos/tests/brscan5.nix
index 715191b383cb..9aed742f6de7 100644
--- a/nixos/tests/brscan5.nix
+++ b/nixos/tests/brscan5.nix
@@ -23,6 +23,7 @@ import ./make-test-python.nix ({ pkgs, ...} : {
     };
 
   testScript = ''
+    import re
     # sane loads libsane-brother5.so.1 successfully, and scanimage doesn't die
     strace = machine.succeed('strace scanimage -L 2>&1').split("\n")
     regexp = 'openat\(.*libsane-brother5.so.1", O_RDONLY|O_CLOEXEC\) = \d\d*$'
