From: "Patrick Hilhorst" <git@hilhorst.be>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/tests/sway: add check that sway quits
Date: Fri, 25 Jun 2021 00:07:40 +0000
Message-ID: <128055.patch.ad1141b5289c@nixpkgs.nixlore.dev>
In-Reply-To: <128055@nixpkgs.nixlore.dev>
References: <128055@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/128055/commits/ad1141b5289c1d87f6ec869828cb3acf205b13d7
X-GitHub-Login: Synthetica9
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We used to check that sway quits _succesfully_.
However, since 73d7f08b4d89b1af213db5db34e6f39518d88634
disabled this, we'll add another check to see it quits _at all_.

cc @primeos
---
 nixos/tests/sway.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/nixos/tests/sway.nix b/nixos/tests/sway.nix
index 21900ee4c014..01240ef572a6 100644
--- a/nixos/tests/sway.nix
+++ b/nixos/tests/sway.nix
@@ -104,6 +104,8 @@ import ./make-test-python.nix ({ pkgs, lib, ...} :
 
     # Exit Sway and verify process exit status 0:
     machine.succeed("su - alice -c 'swaymsg exit || true'")
+    machine.wait_until_fails("pgrep -x sway")
+
     # TODO: Sway currently segfaults after "swaymsg exit" but only in this VM test:
     # machine # [  104.090032] sway[921]: segfault at 3f800008 ip 00007f7dbdc25f10 sp 00007ffe282182f8 error 4 in libwayland-server.so.0.1.0[7f7dbdc1f000+8000]
     # machine.wait_for_file("/tmp/sway-exit-ok")
