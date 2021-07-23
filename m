From: "Artturin" <Artturin@artturin.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] hplip: hardcode ppdc path to fix #44230 the ppdc: Warning - overlapping filename can be ignored https://bugs.launchpad.net/hplip/+bug/1756967
Date: Fri, 23 Jul 2021 08:47:11 +0000
Message-ID: <131200.patch.607be851e4ad@nixpkgs.nixlore.dev>
In-Reply-To: <131200@nixpkgs.nixlore.dev>
References: <131200@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/131200/commits/607be851e4ad39f724ac182053513c7ba3169d70
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 46c7445c34fbd71118b217593b906e3e9df3caa2)
---
 pkgs/misc/drivers/hplip/default.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/misc/drivers/hplip/default.nix b/pkgs/misc/drivers/hplip/default.nix
index 98a67a75f0bc..0decad90ae3c 100644
--- a/pkgs/misc/drivers/hplip/default.nix
+++ b/pkgs/misc/drivers/hplip/default.nix
@@ -102,6 +102,10 @@ python3Packages.buildPythonApplication {
   ];
 
   prePatch = ''
+    # https://github.com/NixOS/nixpkgs/issues/44230
+    substituteInPlace createPPD.sh \
+    --replace ppdc "${cups}/bin/ppdc"
+
     # HPLIP hardcodes absolute paths everywhere. Nuke from orbit.
     find . -type f -exec sed -i \
       -e s,/etc/hp,$out/etc/hp,g \
