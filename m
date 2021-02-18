From: =?utf-8?q?Dominik_Xaver_H=C3=B6rl?= <hoe.dom@gmx.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] nixos: don't set systemConfig for stage-2
Date: Thu, 18 Feb 2021 08:59:37 +0000
Message-ID: <113570.patch.61d746a7d30e@nixpkgs.nixlore.dev>
In-Reply-To: <113570@nixpkgs.nixlore.dev>
References: <113570@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113570/commits/61d746a7d30e509f5081955cdb51f32024ed3294
X-GitHub-Login: xaverdh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Since c4f910f55015b150bebe3d3ecdea76c1aa8bbcca, this is no longer
needed, because stage-2 is already generated with the path hard wired anyway.
---
 .../system/boot/loader/init-script/init-script-builder.sh        | 1 -
 1 file changed, 1 deletion(-)

diff --git a/nixos/modules/system/boot/loader/init-script/init-script-builder.sh b/nixos/modules/system/boot/loader/init-script/init-script-builder.sh
index 2a1ec479fea0..bd3fc64999da 100644
--- a/nixos/modules/system/boot/loader/init-script/init-script-builder.sh
+++ b/nixos/modules/system/boot/loader/init-script/init-script-builder.sh
@@ -49,7 +49,6 @@ addEntry() {
       echo "#!/bin/sh"
       echo "# $name"
       echo "# created by init-script-builder.sh"
-      echo "export systemConfig=$(readlink -f $path)"
       echo "exec $stage2"
     )"
 
