From: "lucasew" <lucas59356@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] OVMF: mark broken on x86_64-darwin
Date: Sat, 08 Apr 2023 15:48:45 +0000
Message-ID: <225308.patch.f9c75832e57d@nixpkgs.nixlore.dev>
In-Reply-To: <225308@nixpkgs.nixlore.dev>
References: <225308@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/225308/commits/f9c75832e57de2b95516dc01941c79aaf8c5c07c
X-GitHub-Login: lucasew
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: lucasew <lucas59356@gmail.com>
---
 pkgs/applications/virtualization/OVMF/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/applications/virtualization/OVMF/default.nix b/pkgs/applications/virtualization/OVMF/default.nix
index 7350765ab5d2..024b630fcbb6 100644
--- a/pkgs/applications/virtualization/OVMF/default.nix
+++ b/pkgs/applications/virtualization/OVMF/default.nix
@@ -90,5 +90,6 @@ edk2.mkDerivation projectDscPath (finalAttrs: {
     license = lib.licenses.bsd2;
     inherit (edk2.meta) platforms;
     maintainers = [ lib.maintainers.raitobezarius ];
+    broken = stdenv.isx86_64 && stdenv.isDarwin;
   };
 })
