From: "Florian Klink" <flokli@flokli.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] dockerTools.usrBinEnv: add
Date: Wed, 25 Aug 2021 13:24:26 +0000
Message-ID: <135670.patch.14b61efa8736@nixpkgs.nixlore.dev>
In-Reply-To: <135670@nixpkgs.nixlore.dev>
References: <135670@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/135670/commits/14b61efa8736771a7ab549ede5b92bbbbaa5bef7
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This provides a /usr/bin/env, for shell scripts using the
"/usr/bin/env executable" shebang.
---
 pkgs/build-support/docker/default.nix | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/pkgs/build-support/docker/default.nix b/pkgs/build-support/docker/default.nix
index 832d2949a1aa..9e4709dd9bf8 100644
--- a/pkgs/build-support/docker/default.nix
+++ b/pkgs/build-support/docker/default.nix
@@ -759,6 +759,13 @@ rec {
     ];
   };
 
+  # This provides a /usr/bin/env, for shell scripts using the
+  # "#!/usr/bin/env executable" shebang.
+  usrBinEnv = runCommand "usr-bin-env" { } ''
+    mkdir -p $out/usr/bin
+    ln -s ${pkgs.coreutils}/bin/env $out/usr/bin
+  '';
+
   # This provides /bin/sh, pointing to bashInteractive.
   binSh = runCommand "bin-sh" { } ''
     mkdir -p $out/bin
