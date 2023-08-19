From: "Adam Joseph" <adam@westernsemico.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 25/27] top-level/stage.nix: deprecate pkgsCross
Date: Sat, 19 Aug 2023 01:19:31 +0000
Message-ID: <250073.patch.1d454c21f7c1@nixpkgs.nixlore.dev>
In-Reply-To: <250073@nixpkgs.nixlore.dev>
References: <250073@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/250073/commits/1d454c21f7c10bae092add48b53ef4af1325eaaf
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/stage.nix | 8 +++++---
 1 file changed, 5 insertions(+), 3 deletions(-)

diff --git a/pkgs/top-level/stage.nix b/pkgs/top-level/stage.nix
index ea705343c036..9c8b9f6fb4dc 100644
--- a/pkgs/top-level/stage.nix
+++ b/pkgs/top-level/stage.nix
@@ -178,9 +178,11 @@ let
     # that target system. For instance, pkgsCross.raspberryPi.hello,
     # will refer to the "hello" package built for the ARM6-based
     # Raspberry Pi.
-    pkgsCross = lib.mapAttrs (n: crossSystem:
-                              nixpkgsFun { inherit crossSystem; })
-                              lib.systems.examples;
+    pkgsCross =
+      lib.mapAttrs (n: crossSystem:
+        lib.warn "pkgsCross is deprecated; please use pkgsOn instead"
+          (nixpkgsFun { inherit crossSystem; }))
+        lib.systems.examples;
 
     pkgsOn =
       (lib.flip lib.mapAttrs) lib.systems.parse.cpuTypes (cpu: _:
