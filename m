From: "Emily" <vcs@emily.moe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 02/15] nixos/kexec-boot: add `kexecTarball`
Date: Mon, 28 Nov 2022 07:53:17 +0000
Message-ID: <203415.patch.03a5cc692fa6@nixpkgs.nixlore.dev>
In-Reply-To: <203415@nixpkgs.nixlore.dev>
References: <203415@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/203415/commits/03a5cc692fa68dd055b01f52aee446f26475e3ec
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/installer/netboot/netboot.nix | 18 ++++++++++++++++++
 1 file changed, 18 insertions(+)

diff --git a/nixos/modules/installer/netboot/netboot.nix b/nixos/modules/installer/netboot/netboot.nix
index d1fc5c4466e4..c2d5fffffee7 100644
--- a/nixos/modules/installer/netboot/netboot.nix
+++ b/nixos/modules/installer/netboot/netboot.nix
@@ -132,6 +132,24 @@ with lib;
       }
     ];
 
+    # A tarball of the kexecTree files for convenient download and transfer.
+    system.build.kexecTarball = let
+      baseName = "nixos-kexec-${config.system.nixos.label}-${pkgs.stdenv.hostPlatform.system}";
+    in pkgs.runCommandNoCC "${baseName}.tar.zst" {} ''
+      ln -s -- ${config.system.build.kexecTree} ${lib.escapeShellArg baseName}
+      # Set mode `u+w` to make it easier to `rm -r` or tweak
+      # the extracted tree.
+      tar \
+        --sort=name \
+        --owner=0 \
+        --group=0 \
+        --numeric-owner \
+        --mode=u+w \
+        --dereference \
+        -c -- ${lib.escapeShellArg baseName} \
+        | ${pkgs.zstd}/bin/zstd -10 -T$NIX_BUILD_CORES > $out
+    '';
+
     boot.loader.timeout = 10;
 
     boot.postBootCommands =
