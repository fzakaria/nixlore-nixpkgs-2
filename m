From: "Tim Windelschmidt" <tim@monogon.tech>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] dockerTools: add extraPackages to streamNixShellImage
Date: Mon, 09 Oct 2023 20:20:25 +0000
Message-ID: <260064.patch.970875d3fb77@nixpkgs.nixlore.dev>
In-Reply-To: <260064@nixpkgs.nixlore.dev>
References: <260064@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/260064/commits/970875d3fb77760cf36a458c40152f216c4bc08c
X-GitHub-Login: fionera
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/build-support/docker/default.nix | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/pkgs/build-support/docker/default.nix b/pkgs/build-support/docker/default.nix
index 1ac0a69f7451..dcfa26cdf70a 100644
--- a/pkgs/build-support/docker/default.nix
+++ b/pkgs/build-support/docker/default.nix
@@ -1072,6 +1072,8 @@ rec {
       command ? null
     , # Same as `command`, but runs the command in a non-interactive shell instead. See `--run` in `man nix-shell`
       run ? null
+    , # Additional packages to add to the image, these will also be hardcoded into the exposed PATH
+      extraPackages ? []
     }:
       assert lib.assertMsg (! (drv.drvAttrs.__structuredAttrs or false))
         "streamNixShellImage: Does not work with the derivation ${drv.name} because it uses __structuredAttrs";
@@ -1084,7 +1086,7 @@ rec {
           exec ${lib.escapeShellArg (stringValue drv.drvAttrs.builder)} ${lib.escapeShellArgs (map stringValue drv.drvAttrs.args)}
         '';
 
-        staticPath = "${dirOf shell}:${lib.makeBinPath [ builder ]}";
+        staticPath = "${dirOf shell}:${lib.makeBinPath ([ builder ] ++ extraPackages)}";
 
         # https://github.com/NixOS/nix/blob/2.8.0/src/nix-build/nix-build.cc#L493-L526
         rcfile = writeText "nix-shell-rc" ''
