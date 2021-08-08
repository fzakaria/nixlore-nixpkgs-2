From: "symphorien" <symphorien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/nitter: systemd unit hardening
Date: Sun, 08 Aug 2021 11:35:39 +0000
Message-ID: <133098.r724892414@nixpkgs.nixlore.dev>
In-Reply-To: <133098@nixpkgs.nixlore.dev>
References: <133098@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/133098#pullrequestreview-724892414
X-GitHub-Login: symphorien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

The capabilityboundingset is too strict when the port is below 1024: the test fails with
```diff
diff --git a/nixos/tests/nitter.nix b/nixos/tests/nitter.nix
index e17f1c47343..84fa996189b 100644
--- a/nixos/tests/nitter.nix
+++ b/nixos/tests/nitter.nix
@@ -6,11 +6,12 @@ import ./make-test-python.nix ({ pkgs, ... }:
 
   nodes.machine = {
     services.nitter.enable = true;
+    services.nitter.server.port = 80;
   };
 
   testScript = ''
     machine.wait_for_unit("nitter.service")
-    machine.wait_for_open_port("8080")
-    machine.succeed("curl --fail http://localhost:8080/")
+    machine.wait_for_open_port("80")
+    machine.succeed("curl --fail http://localhost:80/")
   '';
 })
```
