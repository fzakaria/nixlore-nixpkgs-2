From: "Patryk Wychowaniec" <wychowaniec.patryk@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] lxd: add `wait_for_file()` to ensure LXD is actually running
Date: Wed, 09 Sep 2020 15:28:16 +0000
Message-ID: <97550.patch.93b8435915e9@nixpkgs.nixlore.dev>
In-Reply-To: <97550@nixpkgs.nixlore.dev>
References: <97550@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/97550/commits/93b8435915e9bbc8efe0c9c40a1d981cebaa795c
X-GitHub-Login: Patryk27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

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
