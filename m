From: "lucasew" <lucas59356@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/append-initrd-secrets: fix shebang #135556
Date: Tue, 24 Aug 2021 13:38:30 +0000
Message-ID: <135556.patch.7771637e9fca@nixpkgs.nixlore.dev>
In-Reply-To: <135556@nixpkgs.nixlore.dev>
References: <135556@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/135556/commits/7771637e9fca0402c388d76fe626dff3933ce516
X-GitHub-Login: lucasew
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

see
- https://gist.github.com/superherointj/5c2a8574e63366f2c4df4cf3506ee0f3
- https://github.com/lucasew/playground/blob/master/poc/subprocess_shebang

Signed-off-by: lucasew <lucas59356@gmail.com>
---
 nixos/modules/system/boot/stage-1.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/system/boot/stage-1.nix b/nixos/modules/system/boot/stage-1.nix
index 03133fa1bc43..42d98de791c2 100644
--- a/nixos/modules/system/boot/stage-1.nix
+++ b/nixos/modules/system/boot/stage-1.nix
@@ -347,7 +347,7 @@ let
       compressorExe = initialRamdisk.compressorExecutableFunction pkgs;
     in pkgs.writeScriptBin "append-initrd-secrets"
       ''
-        #!${pkgs.bash}/bin/bash -e
+        #!/usr/bin/env bash
         function usage {
           echo "USAGE: $0 INITRD_FILE" >&2
           echo "Appends this configuration's secrets to INITRD_FILE" >&2
