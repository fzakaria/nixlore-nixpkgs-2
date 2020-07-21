From: "Adrian Gierakowski" <agierakowski@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] build-support/docker: fix customisation-layer for streamLayeredImage (MacOS)
Date: Tue, 21 Jul 2020 17:53:08 +0000
Message-ID: <93601.patch.1eda9ccdbcb7@nixpkgs.nixlore.dev>
In-Reply-To: <93601@nixpkgs.nixlore.dev>
References: <93601@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/93601/commits/1eda9ccdbcb7841517ad526d2719a35943183dbb
X-GitHub-Login: adrian-gierakowski
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

to avoid error described in https://github.com/NixOS/nix/pull/3321#issuecomment-647008485

the problem manifests itself when building streamLayeredImage in single user mode
on MacOS using method described in https://github.com/NixOS/nixpkgs/pull/91084#issuecomment-659151764
(via a remote builder)
---
 pkgs/build-support/docker/default.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/build-support/docker/default.nix b/pkgs/build-support/docker/default.nix
index bf815af6f7c0..1647089e53dd 100644
--- a/pkgs/build-support/docker/default.nix
+++ b/pkgs/build-support/docker/default.nix
@@ -719,7 +719,8 @@ rec {
          os = "linux";
       });
       customisationLayer = runCommand "${name}-customisation-layer" { inherit extraCommands; } ''
-        cp -r ${contentsEnv}/ $out
+        mkdir $out
+        cp -r ${contentsEnv}/* $out/
 
         if [[ -n $extraCommands ]]; then
           chmod u+w $out
