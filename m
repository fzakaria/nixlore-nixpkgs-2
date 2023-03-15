From: "Bobby Rong" <rjl931189261@126.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 13/13] nixosTests.xfce: silence a deprecation warning
Date: Wed, 15 Mar 2023 07:41:15 +0000
Message-ID: <221278.patch.49ca01bf9d93@nixpkgs.nixlore.dev>
In-Reply-To: <221278@nixpkgs.nixlore.dev>
References: <221278@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/221278/commits/49ca01bf9d93907ef7255289ced1b99797eea79c
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

trace: warning: Module argument `nodes.machine.config` is deprecated. Use `nodes.machine` instead.
---
 nixos/tests/xfce.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/tests/xfce.nix b/nixos/tests/xfce.nix
index 31f00f77c40d..3758ccbccf42 100644
--- a/nixos/tests/xfce.nix
+++ b/nixos/tests/xfce.nix
@@ -26,7 +26,7 @@ import ./make-test-python.nix ({ pkgs, ...} : {
     };
 
   testScript = { nodes, ... }: let
-    user = nodes.machine.config.users.users.alice;
+    user = nodes.machine.users.users.alice;
   in ''
       machine.wait_for_x()
       machine.wait_for_file("${user.home}/.Xauthority")
