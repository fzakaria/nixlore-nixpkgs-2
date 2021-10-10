From: =?utf-8?q?Janne_He=C3=9F?= <janne@hess.ooo>
To: nixpkgs@nixlore.dev
Subject: [PATCH 13/14] nixos/switch-to-configuration: Handle stopped sockets
Date: Sun, 10 Oct 2021 16:20:24 +0000
Message-ID: <141192.patch.ad09f7be1436@nixpkgs.nixlore.dev>
In-Reply-To: <141192@nixpkgs.nixlore.dev>
References: <141192@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/141192/commits/ad09f7be1436dfbe043c58f2c85c2da8f8445622
X-GitHub-Login: dasJ
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The previous logic failed to detect that units were socket-activated
when the socket was stopped before switch-to-configuration was run. This
commit fixes that and also starts the socket in question.
---
 .../system/activation/switch-to-configuration.pl    | 13 +++++++------
 1 file changed, 7 insertions(+), 6 deletions(-)

diff --git a/nixos/modules/system/activation/switch-to-configuration.pl b/nixos/modules/system/activation/switch-to-configuration.pl
index 745a150eb70c..638998ac1840 100644
--- a/nixos/modules/system/activation/switch-to-configuration.pl
+++ b/nixos/modules/system/activation/switch-to-configuration.pl
@@ -180,12 +180,13 @@ sub handleModifiedUnit {
                     @sockets = ("$baseName.socket");
                 }
                 foreach my $socket (@sockets) {
-                    if (defined $activePrev->{$socket}) {
-                        # Only restart sockets that actually
-                        # exist in new configuration
-                        if (-e "$out/etc/systemd/system/$socket") {
-                            $socketActivated = 1;
-                            $unitsToStop->{$unit} = 1;
+                    if (-e "$out/etc/systemd/system/$socket") {
+                        $socketActivated = 1;
+                        $unitsToStop->{$unit} = 1;
+                        # If the socket was not running previously,
+                        # start it now.
+                        if (not defined $activePrev->{$socket}) {
+                            $unitsToStart->{$socket} = 1;
                         }
                     }
                 }
