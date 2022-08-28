From: "Michael Hanley" <me@hanleym.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] smartmontools: fix lib.optional -> lib.optionals
Date: Sun, 28 Aug 2022 12:32:33 +0000
Message-ID: <188621.patch.26afe025c786@nixpkgs.nixlore.dev>
In-Reply-To: <188621@nixpkgs.nixlore.dev>
References: <188621@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/188621/commits/26afe025c78608b9671135dbdf5286e5c819a8f5
X-GitHub-Login: hanleym
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixes the following errror when `enableMail=true`:
```
error: cannot coerce a list to a string
```

See: https://discourse.nixos.org/t/lib-optional-considered-harmful/7081
---
 pkgs/tools/system/smartmontools/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/tools/system/smartmontools/default.nix b/pkgs/tools/system/smartmontools/default.nix
index 10ec02369dc8..d7bc0a2cb829 100644
--- a/pkgs/tools/system/smartmontools/default.nix
+++ b/pkgs/tools/system/smartmontools/default.nix
@@ -18,7 +18,7 @@ let
     sha256 = "sha256-0dtLev4JjeHsS259+qOgg19rz4yjkeX4D3ooUgS4RTI=";
     name = "smartmontools-drivedb.h";
   };
-  scriptPath = lib.makeBinPath ([ gnused ] ++ lib.optional enableMail [ inetutils mailutils ]);
+  scriptPath = lib.makeBinPath ([ gnused ] ++ lib.optionals enableMail [ inetutils mailutils ]);
 
 in
 stdenv.mkDerivation rec {
