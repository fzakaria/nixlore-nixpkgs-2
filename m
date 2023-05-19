From: "Philipp Schuster" <phip1611@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] linux: keep kernel config file after build
Date: Fri, 19 May 2023 17:07:10 +0000
Message-ID: <232859.patch.66b54fa88b32@nixpkgs.nixlore.dev>
In-Reply-To: <232859@nixpkgs.nixlore.dev>
References: <232859@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/232859/commits/66b54fa88b322ce9054daf47aa226403a147f4fe
X-GitHub-Login: phip1611
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We keep the config as sometimes it is useful to check if the kernel
build altered the config. This might happen if the config can't be
used as is in the Nix environment. For example, if rustc is missing,
the CONFIG_RUST=y option would be unset. This helps debugging.
---
 pkgs/os-specific/linux/kernel/manual-config.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/os-specific/linux/kernel/manual-config.nix b/pkgs/os-specific/linux/kernel/manual-config.nix
index 6d1ad766d684..1ac47586f4fc 100644
--- a/pkgs/os-specific/linux/kernel/manual-config.nix
+++ b/pkgs/os-specific/linux/kernel/manual-config.nix
@@ -301,7 +301,10 @@ stdenv.mkDerivation ({
       else "install"))
   ];
 
-  postInstall = optionalString isModular ''
+  postInstall = ''
+      mkdir -p $out
+      cp .config $out/.config
+    '' + optionalString isModular ''
     if [ -z "''${dontStrip-}" ]; then
       installFlagsArray+=("INSTALL_MOD_STRIP=1")
     fi
