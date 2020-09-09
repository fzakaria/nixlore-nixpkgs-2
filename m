From: "Patryk Wychowaniec" <wychowaniec.patryk@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] lxd: add `wait_for_file()` to ensure LXD is actually running
Date: Wed, 09 Sep 2020 20:15:59 +0000
Message-ID: <97593.patch.567bec03f54a@nixpkgs.nixlore.dev>
In-Reply-To: <97593@nixpkgs.nixlore.dev>
References: <97593@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/97593/commits/567bec03f54a29892b67d16b95c7cd81fc8966ef
X-GitHub-Login: Patryk27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 93b8435915e9bbc8efe0c9c40a1d981cebaa795c)
---
 nixos/tests/lxd.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/nixos/tests/lxd.nix b/nixos/tests/lxd.nix
index bf81fdd3edf1..0ee3084f246b 100644
--- a/nixos/tests/lxd.nix
+++ b/nixos/tests/lxd.nix
@@ -68,6 +68,7 @@ in {
   testScript = ''
     machine.wait_for_unit("sockets.target")
     machine.wait_for_unit("lxd.service")
+    machine.wait_for_file("/var/lib/lxd/unix.socket")
 
     # It takes additional second for lxd to settle
     machine.sleep(1)
