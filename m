From: "Ryan Burns" <rtburns@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] pkgs/top-level/stage: force elfv2 on static powerpc64-linux
Date: Tue, 16 Mar 2021 03:03:01 +0000
Message-ID: <116495.patch.7b9c1dbd2821@nixpkgs.nixlore.dev>
In-Reply-To: <116495@nixpkgs.nixlore.dev>
References: <116495@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/116495/commits/7b9c1dbd28218c68e923f5226705f2cb10b44390
X-GitHub-Login: r-burns
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The staging logic reconstructs the target platform, discarding
powerpc64's custom gcc.abi = elfv2 setup. Musl requires ELFv2 ABI so
this should be set unconditionally here.
---
 pkgs/top-level/stage.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/top-level/stage.nix b/pkgs/top-level/stage.nix
index 8fc460ca5227..77f3cc677f65 100644
--- a/pkgs/top-level/stage.nix
+++ b/pkgs/top-level/stage.nix
@@ -227,6 +227,8 @@ let
           }.${stdenv.hostPlatform.parsed.abi.name}
             or lib.systems.parse.abis.musl;
         };
+      } // lib.optionalAttrs (stdenv.hostPlatform.system == "powerpc64-linux") {
+        gcc.abi = "elfv2";
       };
     });
   };
