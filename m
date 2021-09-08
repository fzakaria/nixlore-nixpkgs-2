From: =?utf-8?q?Janne_He=C3=9F?= <janne@hess.ooo>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/stage-2-init: Pass arguments
Date: Wed, 08 Sep 2021 18:28:44 +0000
Message-ID: <137122.patch.42c0e2039563@nixpkgs.nixlore.dev>
In-Reply-To: <137122@nixpkgs.nixlore.dev>
References: <137122@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/137122/commits/42c0e2039563d8c89afcab299cdbb411a332cd6b
X-GitHub-Login: dasJ
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

When running systemd in stage 1, it will pass arguments to the stage 2
systemd, requesting deserialization of the state. Pass these arguments
to make that work.
---
 nixos/modules/system/boot/stage-2-init.sh | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/system/boot/stage-2-init.sh b/nixos/modules/system/boot/stage-2-init.sh
index a90f58042d2d..fcbef6a464d2 100755
--- a/nixos/modules/system/boot/stage-2-init.sh
+++ b/nixos/modules/system/boot/stage-2-init.sh
@@ -173,4 +173,4 @@ echo "starting systemd..."
 PATH=/run/current-system/systemd/lib/systemd:@fsPackagesPath@ \
     LOCALE_ARCHIVE=/run/current-system/sw/lib/locale/locale-archive @systemdUnitPathEnvVar@ \
     TZDIR=/etc/zoneinfo \
-    exec @systemdExecutable@
+    exec @systemdExecutable@ "$@"
