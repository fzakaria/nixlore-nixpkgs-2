From: "Bob van der Linden" <bobvanderlinden@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos: only run iso and boot tests on stable branch
Date: Sun, 20 Feb 2022 14:32:19 +0000
Message-ID: <161070.patch.62b22be77561@nixpkgs.nixlore.dev>
In-Reply-To: <161070@nixpkgs.nixlore.dev>
References: <161070@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/161070/commits/62b22be77561824ba28659b7e82c68c2e2bf90d2
X-GitHub-Login: bobvanderlinden
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/release-combined.nix | 24 ++++++++++++++----------
 1 file changed, 14 insertions(+), 10 deletions(-)

diff --git a/nixos/release-combined.nix b/nixos/release-combined.nix
index ee3f3d19174e..620d1c2b1932 100644
--- a/nixos/release-combined.nix
+++ b/nixos/release-combined.nix
@@ -48,18 +48,22 @@ in rec {
       constituents = pkgs.lib.concatLists [
         [ "nixos.channel" ]
         (onFullSupported "nixos.dummy")
-        (onAllSupported "nixos.iso_minimal")
-        (onSystems ["x86_64-linux" "aarch64-linux"] "nixos.amazonImage")
-        (onSystems ["x86_64-linux"] "nixos.iso_plasma5")
-        (onSystems ["x86_64-linux"] "nixos.iso_gnome")
+
+        (pkgs.lib.optionals stableBranch (pkgs.lib.concatLists [
+          (onAllSupported "nixos.iso_minimal")
+          (onSystems ["x86_64-linux" "aarch64-linux"] "nixos.amazonImage")
+          (onSystems ["x86_64-linux"] "nixos.iso_plasma5")
+          (onSystems ["x86_64-linux"] "nixos.iso_gnome")
+          (onSystems ["x86_64-linux"] "nixos.ova")
+          (onSystems ["aarch64-linux"] "nixos.sd_image")
+          (onSystems ["x86_64-linux"] "nixos.tests.boot.biosCdrom")
+          (onSystems ["x86_64-linux"] "nixos.tests.boot.biosUsb")
+          (onSystems ["x86_64-linux"] "nixos.tests.boot.uefiCdrom")
+          (onSystems ["x86_64-linux"] "nixos.tests.boot.uefiUsb")
+        ]))
+
         (onFullSupported "nixos.manual")
-        (onSystems ["x86_64-linux"] "nixos.ova")
-        (onSystems ["aarch64-linux"] "nixos.sd_image")
-        (onSystems ["x86_64-linux"] "nixos.tests.boot.biosCdrom")
-        (onSystems ["x86_64-linux"] "nixos.tests.boot.biosUsb")
         (onFullSupported "nixos.tests.boot-stage1")
-        (onSystems ["x86_64-linux"] "nixos.tests.boot.uefiCdrom")
-        (onSystems ["x86_64-linux"] "nixos.tests.boot.uefiUsb")
         (onSystems ["x86_64-linux"] "nixos.tests.chromium")
         (onFullSupported "nixos.tests.containers-imperative")
         (onFullSupported "nixos.tests.containers-ip")
